import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/formatters.dart';
import 'simulador_provider.dart';

class SimuladorScreen extends ConsumerStatefulWidget {
  const SimuladorScreen({super.key});

  @override
  ConsumerState<SimuladorScreen> createState() => _SimuladorScreenState();
}

class _SimuladorScreenState extends ConsumerState<SimuladorScreen> {
  final _montoCtrl = TextEditingController(text: '5000');
  late final _teaCtrl = TextEditingController(text: '25.00');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _montoCtrl.dispose();
    _teaCtrl.dispose();
    super.dispose();
  }

  void _calcular() {
    if (!_formKey.currentState!.validate()) return;
    final monto = double.tryParse(_montoCtrl.text) ?? 5000;
    ref.read(simuladorProvider.notifier).setMonto(monto);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(simuladorProvider);
    final notifier = ref.read(simuladorProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador Crédito PYME'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Datos del préstamo',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _montoCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Monto a solicitar (S/)',
                          prefixIcon: Icon(Icons.monetization_on_outlined),
                          helperText: 'Mínimo S/ 500, Máximo S/ 100,000',
                        ),
                        validator: (v) {
                          final n = double.tryParse(v ?? '');
                          if (n == null || n < 500) return 'Monto mínimo S/ 500';
                          if (n > 100000) return 'Monto máximo S/ 100,000';
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Text('Plazo: ${state.plazoMeses} meses',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Slider(
                        value: state.plazoMeses.toDouble(),
                        min: 3,
                        max: 72,
                        divisions: 23,
                        label: '${state.plazoMeses} meses',
                        activeColor: AppColors.primary,
                        onChanged: (v) => notifier.setPlazo(v.round()),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('3 meses', style: Theme.of(context).textTheme.bodySmall),
                          Text('72 meses', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _teaCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Tasa (TEA %)',
                          prefixIcon: Icon(Icons.percent),
                        ),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        onChanged: (v) {
                          final n = double.tryParse(v);
                          if (n != null) notifier.setTEA(n / 100);
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('10%', style: Theme.of(context).textTheme.bodySmall),
                          Text('50%', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _calcular,
                          icon: const Icon(Icons.calculate),
                          label: const Text('Simular'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (state.tieneResultado) ...[
                const SizedBox(height: 16),
                _ResultadoCard(resultado: state.resultado!),
                const SizedBox(height: 16),
                _CronogramaTable(cronograma: state.resultado!['cronograma'] as List),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultadoCard extends StatelessWidget {
  final Map<String, dynamic> resultado;
  const _ResultadoCard({required this.resultado});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: AppColors.primary.withValues(alpha: 0.05),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Resultado de la simulación',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Divider(),
            _Row('Monto solicitado', Formatters.currency(resultado['monto'])),
            _Row('Plazo', '${resultado['plazo_meses']} meses'),
            _Row('TEA', '${(resultado['tea'] * 100).toStringAsFixed(1)}%'),
            _Row('Tasa mensual', '${(resultado['tasa_mensual'] * 100).toStringAsFixed(2)}%'),
            const Divider(),
            _Row('Cuota mensual', Formatters.currency(resultado['cuota_mensual']),
              valueStyle: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            _Row('Total intereses', Formatters.currency(resultado['total_interes']),
              valueStyle: const TextStyle(color: AppColors.warning),
            ),
            _Row('Total a pagar', Formatters.currency(resultado['total_pagar']),
              valueStyle: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle? valueStyle;
  const _Row(this.label, this.value, {this.valueStyle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Text(value, style: valueStyle ?? const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _CronogramaTable extends StatelessWidget {
  final List cronograma;
  const _CronogramaTable({required this.cronograma});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cronograma de pagos',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 20,
                headingRowColor: WidgetStateProperty.all(AppColors.primary.withValues(alpha: 0.08)),
                columns: const [
                  DataColumn(label: Text('N°', style: TextStyle(fontWeight: FontWeight.w600))),
                  DataColumn(label: Text('Capital', style: TextStyle(fontWeight: FontWeight.w600))),
                  DataColumn(label: Text('Interés', style: TextStyle(fontWeight: FontWeight.w600))),
                  DataColumn(label: Text('Cuota', style: TextStyle(fontWeight: FontWeight.w600))),
                  DataColumn(label: Text('Saldo', style: TextStyle(fontWeight: FontWeight.w600))),
                ],
                rows: cronograma.map((c) => DataRow(
                  color: WidgetStateProperty.all(
                    c['numero'] % 2 == 0 ? Colors.grey.withValues(alpha: 0.05) : null,
                  ),
                  cells: [
                    DataCell(Text('${c['numero']}')),
                    DataCell(Text(Formatters.currency(c['capital']))),
                    DataCell(Text(Formatters.currency(c['interes']))),
                    DataCell(Text(Formatters.currency(c['cuota']),
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    )),
                    DataCell(Text(Formatters.currency(c['saldo']))),
                  ],
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
