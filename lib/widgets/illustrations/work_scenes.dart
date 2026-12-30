import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../theme/shramashakti_theme.dart';

enum WorkScene { customer, skilledWorker, community }

class WorkSceneIllustration extends StatelessWidget {
  const WorkSceneIllustration({required this.scene, this.height, super.key});

  final WorkScene scene;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: CustomPaint(painter: _WorkScenePainter(scene)),
    );
    return height == null
        ? AspectRatio(aspectRatio: 1.48, child: image)
        : SizedBox(height: height, width: double.infinity, child: image);
  }
}

class _WorkScenePainter extends CustomPainter {
  const _WorkScenePainter(this.scene);
  final WorkScene scene;

  static const _aqua = ShramashaktiColors.aqua;
  static const _teal = ShramashaktiColors.teal;
  static const _deep = ShramashaktiColors.deep;
  static const _skin = Color(0xFFF4BD91);
  static const _skinDark = Color(0xFFD9956A);
  static const _gold = Color(0xFFFFC65C);
  static const _shirt = Color(0xFF70D7C8);
  static const _shirtDark = Color(0xFF158A80);
  static const _trouser = Color(0xFF243D5A);
  static const _outline = Color(0xFF073B3A);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.save();
    canvas.scale(size.width / 400, size.height / 270);
    _paintBackdrop(canvas);
    switch (scene) {
      case WorkScene.customer:
        _paintCustomerScene(canvas);
        break;
      case WorkScene.skilledWorker:
        _paintWorkerScene(canvas);
        break;
      case WorkScene.community:
        _paintCommunityScene(canvas);
        break;
    }
    canvas.restore();
  }

  void _paintBackdrop(Canvas canvas) {
    final background = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF145E59), Color(0xFF0A4644), Color(0xFF082F35)],
      ).createShader(const Rect.fromLTWH(0, 0, 400, 270));
    canvas.drawRect(const Rect.fromLTWH(0, 0, 400, 270), background);
    final orb = Paint()..color = _aqua.withValues(alpha: .1);
    canvas.drawCircle(const Offset(317, 58), 73, orb);
    canvas.drawCircle(
      const Offset(45, 48),
      28,
      Paint()..color = _gold.withValues(alpha: .24),
    );
    final hill = Path()
      ..moveTo(0, 225)
      ..quadraticBezierTo(100, 179, 200, 224)
      ..quadraticBezierTo(304, 267, 400, 212)
      ..lineTo(400, 270)
      ..lineTo(0, 270)
      ..close();
    canvas.drawPath(hill, Paint()..color = _teal.withValues(alpha: .75));
    final floor = Paint()..color = _deep.withValues(alpha: .5);
    canvas.drawOval(const Rect.fromLTWH(38, 231, 324, 23), floor);
  }

  void _paintCustomerScene(Canvas canvas) {
    _drawHouse(canvas);
    _drawPerson(
      canvas,
      centerX: 142,
      groundY: 232,
      scale: 1,
      shirt: _shirt,
      pants: _trouser,
      hair: const Color(0xFF352B38),
      pose: _Pose.phone,
    );
    _drawPhone(canvas, const Offset(181, 128));
    _drawSpeechBubble(
      canvas,
      const Rect.fromLTWH(216, 48, 124, 52),
      'Find a local pro',
    );
    _drawSparkle(canvas, const Offset(73, 123), 7, _gold);
    _drawSparkle(canvas, const Offset(329, 150), 6, _aqua);
  }

  void _paintWorkerScene(Canvas canvas) {
    _drawWallAndWindow(canvas);
    _drawPerson(
      canvas,
      centerX: 215,
      groundY: 232,
      scale: 1.05,
      shirt: _shirtDark,
      pants: _trouser,
      hair: const Color(0xFF302D35),
      pose: _Pose.painting,
      helmet: true,
    );
    _drawPaintRoller(canvas, const Offset(280, 116));
    _drawToolbox(canvas, const Rect.fromLTWH(65, 191, 75, 42));
    _drawSparkle(canvas, const Offset(328, 74), 7, _gold);
    _drawSparkle(canvas, const Offset(80, 132), 5, _aqua);
  }

  void _paintCommunityScene(Canvas canvas) {
    _drawHouse(canvas);
    _drawPerson(
      canvas,
      centerX: 142,
      groundY: 232,
      scale: .9,
      shirt: _shirt,
      pants: _trouser,
      hair: const Color(0xFF352B38),
      pose: _Pose.handshakeLeft,
    );
    _drawPerson(
      canvas,
      centerX: 258,
      groundY: 232,
      scale: .9,
      shirt: _gold,
      pants: _trouser,
      hair: const Color(0xFF302D35),
      pose: _Pose.handshakeRight,
      helmet: true,
    );
    _drawSparkle(canvas, const Offset(90, 78), 7, _aqua);
    _drawSparkle(canvas, const Offset(311, 68), 7, _gold);
    _drawHeart(canvas, const Offset(199, 91));
  }

  void _drawHouse(Canvas canvas) {
    final wall = Paint()..color = const Color(0xFFBCEDE1);
    final roof = Paint()..color = const Color(0xFFF4C86A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(254, 103, 110, 111),
        const Radius.circular(9),
      ),
      wall,
    );
    final roofShape = Path()
      ..moveTo(242, 110)
      ..lineTo(309, 60)
      ..lineTo(377, 110)
      ..close();
    canvas.drawPath(roofShape, roof);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(300, 147, 36, 67),
        const Radius.circular(7),
      ),
      Paint()..color = _teal,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(267, 125, 25, 26),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF80CEC3),
    );
    canvas.drawLine(
      const Offset(279.5, 125),
      const Offset(279.5, 151),
      Paint()
        ..color = _teal
        ..strokeWidth = 2,
    );
    canvas.drawLine(
      const Offset(267, 138),
      const Offset(292, 138),
      Paint()
        ..color = _teal
        ..strokeWidth = 2,
    );
  }

  void _drawWallAndWindow(Canvas canvas) {
    final wall = Paint()..color = const Color(0xFFBCEDE1);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(40, 67, 320, 150),
        const Radius.circular(15),
      ),
      wall,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(76, 92, 83, 70),
        const Radius.circular(7),
      ),
      Paint()..color = const Color(0xFF78C8BD),
    );
    final frame = Paint()
      ..color = _teal
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(76, 92, 83, 70),
        const Radius.circular(7),
      ),
      frame,
    );
    canvas.drawLine(
      const Offset(117.5, 94),
      const Offset(117.5, 160),
      Paint()
        ..color = _teal
        ..strokeWidth = 3,
    );
    canvas.drawLine(
      const Offset(78, 127),
      const Offset(157, 127),
      Paint()
        ..color = _teal
        ..strokeWidth = 3,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(185, 165, 136, 52),
        const Radius.circular(12),
      ),
      Paint()..color = const Color(0xFFD6B78D),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(197, 152, 109, 18),
        const Radius.circular(9),
      ),
      Paint()..color = const Color(0xFFE8D2AD),
    );
  }

  void _drawPerson(
    Canvas canvas, {
    required double centerX,
    required double groundY,
    required double scale,
    required Color shirt,
    required Color pants,
    required Color hair,
    required _Pose pose,
    bool helmet = false,
  }) {
    canvas.save();
    canvas.translate(centerX, groundY);
    canvas.scale(scale);
    final outline = Paint()
      ..color = _outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..style = PaintingStyle.fill;
    // Legs and sturdy shoes.
    fill.color = pants;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-24, -55, 19, 42),
        const Radius.circular(8),
      ),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(5, -55, 19, 42),
        const Radius.circular(8),
      ),
      fill,
    );
    canvas.drawLine(const Offset(-15, -52), const Offset(-15, -15), outline);
    canvas.drawLine(const Offset(14, -52), const Offset(14, -15), outline);
    fill.color = _deep;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-28, -17, 29, 13),
        const Radius.circular(6),
      ),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3, -17, 30, 13),
        const Radius.circular(6),
      ),
      fill,
    );
    // Shirt and arms.
    fill.color = shirt;
    final torso = Path()
      ..moveTo(-23, -113)
      ..quadraticBezierTo(0, -128, 23, -113)
      ..lineTo(29, -57)
      ..quadraticBezierTo(0, -47, -29, -57)
      ..close();
    canvas.drawPath(torso, fill);
    canvas.drawPath(torso, outline);
    canvas.drawLine(const Offset(-20, -104), const Offset(-39, -76), outline);
    canvas.drawLine(const Offset(20, -104), const Offset(38, -85), outline);
    fill.color = _skin;
    canvas.drawCircle(const Offset(-40, -73), 7, fill);
    canvas.drawCircle(const Offset(39, -82), 7, fill);
    // Neck and face.
    fill.color = _skinDark;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-8, -135, 16, 19),
        const Radius.circular(5),
      ),
      fill,
    );
    fill.color = _skin;
    canvas.drawOval(const Rect.fromLTWH(-23, -177, 46, 50), fill);
    canvas.drawOval(const Rect.fromLTWH(-23, -177, 46, 50), outline);
    fill.color = hair;
    final hairShape = Path()
      ..moveTo(-24, -157)
      ..quadraticBezierTo(-23, -184, 3, -181)
      ..quadraticBezierTo(24, -179, 22, -157)
      ..quadraticBezierTo(4, -170, -9, -163)
      ..quadraticBezierTo(-18, -157, -24, -157)
      ..close();
    canvas.drawPath(hairShape, fill);
    if (helmet) {
      final hat = Paint()..color = _gold;
      canvas.drawArc(
        const Rect.fromLTWH(-28, -188, 56, 34),
        math.pi,
        math.pi,
        true,
        hat,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-32, -160, 64, 7),
          const Radius.circular(4),
        ),
        hat,
      );
    }
    final eyePaint = Paint()
      ..color = _deep
      ..strokeWidth = 2.3
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(const Offset(-8, -151), 2.3, eyePaint);
    canvas.drawCircle(const Offset(8, -151), 2.3, eyePaint);
    final smile = Path()
      ..moveTo(-6, -139)
      ..quadraticBezierTo(0, -134, 7, -139);
    canvas.drawPath(
      smile,
      Paint()
        ..color = _outline
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
    // Trade tool or phone hand gesture.
    if (pose == _Pose.phone) {
      canvas.drawLine(const Offset(35, -84), const Offset(45, -106), outline);
    } else if (pose == _Pose.painting) {
      canvas.drawLine(const Offset(35, -84), const Offset(55, -124), outline);
    } else if (pose == _Pose.handshakeLeft) {
      canvas.drawLine(const Offset(35, -84), const Offset(58, -105), outline);
    } else if (pose == _Pose.handshakeRight) {
      canvas.drawLine(const Offset(-35, -78), const Offset(-58, -104), outline);
    }
    canvas.restore();
  }

  void _drawPhone(Canvas canvas, Offset position) {
    final shadow = Paint()..color = _deep.withValues(alpha: .4);
    canvas.drawOval(
      Rect.fromCenter(
        center: position + const Offset(6, 70),
        width: 45,
        height: 10,
      ),
      shadow,
    );
    final paint = Paint()..color = _aqua;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: position, width: 37, height: 55),
        const Radius.circular(8),
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: position, width: 30, height: 44),
        const Radius.circular(5),
      ),
      Paint()..color = const Color(0xFF073B3A),
    );
    canvas.drawCircle(
      position + const Offset(0, 18),
      2,
      Paint()..color = _softWhite,
    );
    _drawSmallPerson(canvas, position + const Offset(0, -3));
  }

  static const _softWhite = Color(0xFFDDF8F4);

  void _drawSmallPerson(Canvas canvas, Offset center) {
    canvas.drawCircle(center + const Offset(0, -6), 5, Paint()..color = _gold);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center + const Offset(0, 4),
          width: 14,
          height: 11,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = _softWhite,
    );
  }

  void _drawSpeechBubble(Canvas canvas, Rect rect, String text) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(15)),
      Paint()..color = _softWhite,
    );
    final tail = Path()
      ..moveTo(rect.left + 20, rect.bottom - 1)
      ..lineTo(rect.left + 11, rect.bottom + 9)
      ..lineTo(rect.left + 37, rect.bottom - 2)
      ..close();
    canvas.drawPath(tail, Paint()..color = _softWhite);
    final paragraph = _makeText(
      text,
      color: _deep,
      fontSize: 14,
      weight: FontWeight.w700,
    );
    paragraph.layout(ui.ParagraphConstraints(width: rect.width - 18));
    canvas.drawParagraph(
      paragraph,
      Offset(rect.left + 9, rect.top + (rect.height - paragraph.height) / 2),
    );
  }

  void _drawPaintRoller(Canvas canvas, Offset position) {
    final tool = Paint()
      ..color = _gold
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      position + const Offset(-17, 9),
      position + const Offset(8, 9),
      tool,
    );
    canvas.drawLine(
      position + const Offset(8, 9),
      position + const Offset(8, 27),
      tool,
    );
    canvas.drawLine(
      position + const Offset(8, 27),
      position + const Offset(-5, 41),
      tool,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(position.dx - 22, position.dy - 8, 30, 13),
        const Radius.circular(5),
      ),
      Paint()..color = _aqua,
    );
  }

  void _drawToolbox(Canvas canvas, Rect rect) {
    final box = Paint()..color = _gold;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      box,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(rect.left + 22, rect.top - 10, 31, 14),
        const Radius.circular(5),
      ),
      Paint()..color = _gold,
    );
    canvas.drawLine(
      Offset(rect.left + 36, rect.top - 8),
      Offset(rect.left + 36, rect.bottom - 2),
      Paint()
        ..color = _deep
        ..strokeWidth = 3,
    );
  }

  void _drawHeart(Canvas canvas, Offset center) {
    final path = Path()
      ..moveTo(center.dx, center.dy + 16)
      ..cubicTo(
        center.dx - 28,
        center.dy - 2,
        center.dx - 19,
        center.dy - 22,
        center.dx,
        center.dy - 8,
      )
      ..cubicTo(
        center.dx + 19,
        center.dy - 22,
        center.dx + 28,
        center.dy - 2,
        center.dx,
        center.dy + 16,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = Color(0xFFFF7E8C));
  }

  void _drawSparkle(Canvas canvas, Offset center, double radius, Color color) {
    final path = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..quadraticBezierTo(
        center.dx + 1,
        center.dy - 1,
        center.dx + radius,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx + 1,
        center.dy + 1,
        center.dx,
        center.dy + radius,
      )
      ..quadraticBezierTo(
        center.dx - 1,
        center.dy + 1,
        center.dx - radius,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx - 1,
        center.dy - 1,
        center.dx,
        center.dy - radius,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  ui.Paragraph _makeText(
    String text, {
    required Color color,
    required double fontSize,
    FontWeight weight = FontWeight.normal,
  }) {
    final builder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(textDirection: ui.TextDirection.ltr),
          )
          ..pushStyle(
            ui.TextStyle(color: color, fontSize: fontSize, fontWeight: weight),
          )
          ..addText(text);
    return builder.build();
  }

  @override
  bool shouldRepaint(covariant _WorkScenePainter oldDelegate) =>
      oldDelegate.scene != scene;
}

enum _Pose { phone, painting, handshakeLeft, handshakeRight }
