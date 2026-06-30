import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const AppLogo({super.key, this.size = 120, this.showText = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Image.asset(
            'assets/images/logo_icon.png',
            fit: BoxFit.contain,
          ),
        ),
        if (showText) ...[
          SizedBox(height: size * 0.08),
          Text(
            'LOS ANDES',
            style: TextStyle(
              color: Colors.white,
              fontSize: size * 0.16,
              fontWeight: FontWeight.w800,
              letterSpacing: size * 0.025,
            ),
          ),
        ],
      ],
    );
  }
}
