import 'package:flutter/material.dart';

class CuteFox extends StatelessWidget {
  final double size;
  final bool hasBody;

  const CuteFox({
    super.key,
    this.size = 80.0,
    this.hasBody = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: FoxPainter(hasBody: hasBody),
      ),
    );
  }
}

class FoxPainter extends CustomPainter {
  final bool hasBody;
  
  FoxPainter({required this.hasBody});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double cx = w / 2;
    
    // 1. Draw Body if specified
    if (hasBody) {
      final bodyPaint = Paint()
        ..color = const Color(0xFFFF8A3D)
        ..style = PaintingStyle.fill;
      
      final bodyPath = Path()
        ..moveTo(cx - w * 0.25, h * 0.9)
        ..quadraticBezierTo(cx, h * 0.5, cx + w * 0.25, h * 0.9)
        ..close();
      canvas.drawPath(bodyPath, bodyPaint);
      
      // Draw white chest patch
      final chestPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;
      final chestPath = Path()
        ..moveTo(cx - w * 0.15, h * 0.9)
        ..quadraticBezierTo(cx, h * 0.65, cx + w * 0.15, h * 0.9)
        ..close();
      canvas.drawPath(chestPath, chestPaint);
    }

    // 2. Draw Ears
    final earPaint = Paint()
      ..color = const Color(0xFFFF8A3D)
      ..style = PaintingStyle.fill;
    
    // Left Ear
    final leftEar = Path()
      ..moveTo(w * 0.15, h * 0.45)
      ..lineTo(w * 0.1, h * 0.1)
      ..lineTo(w * 0.4, h * 0.35)
      ..close();
    canvas.drawPath(leftEar, earPaint);

    // Right Ear
    final rightEar = Path()
      ..moveTo(w * 0.85, h * 0.45)
      ..lineTo(w * 0.9, h * 0.1)
      ..lineTo(w * 0.6, h * 0.35)
      ..close();
    canvas.drawPath(rightEar, earPaint);

    // Inner Ears (Pink/Peach)
    final innerEarPaint = Paint()
      ..color = const Color(0xFFFFBBA3)
      ..style = PaintingStyle.fill;
      
    final leftInnerEar = Path()
      ..moveTo(w * 0.19, h * 0.41)
      ..lineTo(w * 0.15, h * 0.17)
      ..lineTo(w * 0.35, h * 0.35)
      ..close();
    canvas.drawPath(leftInnerEar, innerEarPaint);

    final rightInnerEar = Path()
      ..moveTo(w * 0.81, h * 0.41)
      ..lineTo(w * 0.85, h * 0.17)
      ..lineTo(w * 0.65, h * 0.35)
      ..close();
    canvas.drawPath(rightInnerEar, innerEarPaint);

    // 3. Draw Head (Main Face shape)
    final facePaint = Paint()
      ..color = const Color(0xFFFF8A3D)
      ..style = PaintingStyle.fill;
      
    // Cute round face path
    final headRect = Rect.fromLTRB(w * 0.15, h * 0.25, w * 0.85, h * 0.8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(headRect, Radius.circular(w * 0.28)),
      facePaint,
    );

    // 4. White Cheeks (Duolingo fox styled)
    final cheekPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
      
    // Left cheek white highlight
    final leftCheek = Path()
      ..moveTo(w * 0.15, h * 0.6)
      ..quadraticBezierTo(w * 0.15, h * 0.8, w * 0.4, h * 0.8)
      ..quadraticBezierTo(w * 0.45, h * 0.72, w * 0.45, h * 0.6)
      ..quadraticBezierTo(w * 0.3, h * 0.52, w * 0.15, h * 0.6)
      ..close();
    canvas.drawPath(leftCheek, cheekPaint);

    // Right cheek white highlight
    final rightCheek = Path()
      ..moveTo(w * 0.85, h * 0.6)
      ..quadraticBezierTo(w * 0.85, h * 0.8, w * 0.6, h * 0.8)
      ..quadraticBezierTo(w * 0.55, h * 0.72, w * 0.55, h * 0.6)
      ..quadraticBezierTo(w * 0.7, h * 0.52, w * 0.85, h * 0.6)
      ..close();
    canvas.drawPath(rightCheek, cheekPaint);

    // 5. Eyes (Cute shiny circles)
    final eyePaint = Paint()
      ..color = const Color(0xFF2C2643)
      ..style = PaintingStyle.fill;
      
    final leftEyeCenter = Offset(w * 0.33, h * 0.52);
    final rightEyeCenter = Offset(w * 0.67, h * 0.52);
    final eyeRadius = w * 0.06;
    canvas.drawCircle(leftEyeCenter, eyeRadius, eyePaint);
    canvas.drawCircle(rightEyeCenter, eyeRadius, eyePaint);

    // Eye Highlights (White dots)
    final highlightPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(leftEyeCenter.dx - w * 0.02, leftEyeCenter.dy - w * 0.02), w * 0.02, highlightPaint);
    canvas.drawCircle(Offset(rightEyeCenter.dx - w * 0.02, rightEyeCenter.dy - w * 0.02), w * 0.02, highlightPaint);

    // 6. Blush (Cute pink ovals)
    final blushPaint = Paint()
      ..color = const Color(0xFFFF8FA3).withOpacity(0.8)
      ..style = PaintingStyle.fill;
      
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.25, h * 0.63), width: w * 0.1, height: h * 0.06),
      blushPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.75, h * 0.63), width: w * 0.1, height: h * 0.06),
      blushPaint,
    );

    // 7. Cute Nose (Black oval/triangle pointing down)
    final nosePaint = Paint()
      ..color = const Color(0xFF2C2643)
      ..style = PaintingStyle.fill;
    
    final noseCenter = Offset(cx, h * 0.62);
    canvas.drawOval(
      Rect.fromCenter(center: noseCenter, width: w * 0.07, height: h * 0.04),
      nosePaint,
    );

    // Mouth lines (Cute tiny smirk)
    final linePaint = Paint()
      ..color = const Color(0xFF2C2643)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
      
    final mouthPath = Path()
      ..moveTo(cx - w * 0.03, h * 0.66)
      ..quadraticBezierTo(cx - w * 0.01, h * 0.68, cx, h * 0.66)
      ..quadraticBezierTo(cx + w * 0.01, h * 0.68, cx + w * 0.03, h * 0.66);
    canvas.drawPath(mouthPath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
