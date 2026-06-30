import 'package:flutter/material.dart';

class AppColors {
  // ── Brand ──
  static const Color celeste = Color(0xFF1EA7E1);
  static const Color azul = Color(0xFF0095D9);
  static const Color azulOscuro = Color(0xFF006DA6);
  static const Color mountainBlue = Color(0xFF0DA0D5);
  static const Color primary = Color(0xFF1EA7E1);
  static const Color primaryDark = Color(0xFF0095D9);

  // ── Neutrals ──
  static const Color background = Color(0xFFF4F8FB);
  static const Color surface = Colors.white;
  static const Color divider = Color(0xFFE2E8F0);
  static const Color cardBg = Colors.white;
  static const Color shimmerBase = Color(0xFFE2E8F0);
  static const Color shimmerHighlight = Color(0xFFF1F5F9);

  // ── Text ──
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);
  static const Color textOnPrimary = Colors.white;

  // ── Semantic ──
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF1EA7E1);

  // ── Gradients ──
  static const List<Color> brandGradient = [Color(0xFF1EA7E1), Color(0xFF0095D9)];
  static const List<Color> dashboardGradient = [Color(0xFF1EA7E1), Color(0xFF006DA6)];
  static const List<Color> buttonGradient = [Color(0xFF1EA7E1), Color(0xFF0095D9)];
  static const List<Color> loginGradient = [Color(0xFF1EA7E1), Color(0xFF0095D9), Color(0xFF006DA6)];
  static const List<Color> successGradient = [Color(0xFF16A34A), Color(0xFF22C55E)];
  static const List<Color> warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
  static const List<Color> errorGradient = [Color(0xFFDC2626), Color(0xFFEF4444)];
  static const List<Color> surfaceGradient = [Color(0xFFFFFFFF), Color(0xFFF8FAFC)];

  // ── Quick Action Colors ──
  static const Color actionTransfer = Color(0xFF1EA7E1);
  static const Color actionYape = Color(0xFF7C3AED);
  static const Color actionRecarga = Color(0xFF16A34A);
  static const Color actionServicio = Color(0xFFF97316);
  static const Color actionSolicitar = Color(0xFF06B6D4);
  static const Color actionSimular = Color(0xFFEAB308);
  static const Color actionComprobante = Color(0xFF64748B);
  static const Color actionContactar = Color(0xFFD97706);
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const EdgeInsets screenH = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets cardPaddingSm = EdgeInsets.all(12);
}
