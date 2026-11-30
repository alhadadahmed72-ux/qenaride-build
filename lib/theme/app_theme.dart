import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlue = Color(0xFF0D47A1);      // أزرق ملكي أساسي
  static const Color darkBlue = Color(0xFF072A63);         // أزرق داكن للعناوين والقوائم
  static const Color lightBlue = Color(0xFFE3F2FD);        // أزرق فاتح للبطاقات
  static const Color accentBlue = Color(0xFF1976D2);       // أزرق نشط للأزرار والحدود
  static const Color warmGold = Color(0xFFF59E0B);         // لمسة تمييز دافئة متناسقة مع الأزرق
  static const Color scaffoldBg = Color(0xFFF4F7FB);       // خلفية مريحة
  static const Color cardWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
}

class AppTheme {
  static ThemeData get blueTheme {
    return ThemeData(
      primaryColor: AppColors.primaryBlue,
      scaffoldBackgroundColor: AppColors.scaffoldBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryBlue,
        primary: AppColors.primaryBlue,
        secondary: AppColors.accentBlue,
        surface: AppColors.cardWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

/// شخصية كرتونية صعيدية واحدة موحدة للتطبيق
class UpperEgyptMascot extends StatelessWidget {
  final double size;
  final String? badgeText;

  const UpperEgyptMascot({
    super.key,
    this.size = 76,
    this.badgeText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _SaeediCharacterPainter(),
          ),
        ),
        if (badgeText != null && badgeText!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.accentBlue.withOpacity(0.35)),
            ),
            child: Text(
              badgeText!,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBlue,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SaeediCharacterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w * 0.5, h * 0.5);

    final bgPaint = Paint()..color = AppColors.lightBlue;
    canvas.drawCircle(center, w * 0.48, bgPaint);

    final robePaint = Paint()..color = AppColors.primaryBlue;
    final robeRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.22, h * 0.62, w * 0.56, h * 0.34),
      topLeft: Radius.circular(w * 0.22),
      topRight: Radius.circular(w * 0.22),
    );
    canvas.drawRRect(robeRect, robePaint);

    final shawlPaint = Paint()..color = AppColors.warmGold;
    final shawlPath = Path()
      ..moveTo(w * 0.32, h * 0.63)
      ..lineTo(w * 0.50, h * 0.84)
      ..lineTo(w * 0.68, h * 0.63)
      ..close();
    canvas.drawPath(shawlPath, shawlPaint);

    final skinPaint = Paint()..color = const Color(0xFFD69E66);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.43, h * 0.53, w * 0.14, h * 0.12),
        Radius.circular(w * 0.05),
      ),
      skinPaint,
    );

    canvas.drawCircle(Offset(w * 0.5, h * 0.43), w * 0.18, skinPaint);

    final mustachePaint = Paint()..color = const Color(0xFF2B1B12);
    final mustachePath = Path()
      ..moveTo(w * 0.41, h * 0.47)
      ..quadraticBezierTo(w * 0.46, h * 0.44, w * 0.50, h * 0.47)
      ..quadraticBezierTo(w * 0.54, h * 0.44, w * 0.59, h * 0.47)
      ..quadraticBezierTo(w * 0.54, h * 0.50, w * 0.50, h * 0.485)
      ..quadraticBezierTo(w * 0.46, h * 0.50, w * 0.41, h * 0.47)
      ..close();
    canvas.drawPath(mustachePath, mustachePaint);

    final eyePaint = Paint()..color = const Color(0xFF1E293B);
    canvas.drawCircle(Offset(w * 0.44, h * 0.41), w * 0.022, eyePaint);
    canvas.drawCircle(Offset(w * 0.56, h * 0.41), w * 0.022, eyePaint);

    final smilePaint = Paint()
      ..color = const Color(0xFF4A2511)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w * 0.5, h * 0.49), width: w * 0.11, height: w * 0.07),
      0.15,
      2.8,
      false,
      smilePaint,
    );

    final turbanPaint = Paint()..color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.27, h * 0.15, w * 0.46, h * 0.18),
        Radius.circular(w * 0.12),
      ),
      turbanPaint,
    );
    final turbanBandPaint = Paint()..color = AppColors.darkBlue;
    canvas.drawRect(
      Rect.fromLTWH(w * 0.29, h * 0.25, w * 0.42, h * 0.045),
      turbanBandPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
