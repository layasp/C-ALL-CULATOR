import 'package:flutter/material.dart';

class StairPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    var linePaint = Paint()..color = Colors.black45..style = PaintingStyle.stroke..strokeWidth = 1;

    var path = Path()
      ..moveTo(0, size.height) // Bottom left
      ..lineTo(size.width * 0.2, size.height)
      ..lineTo(size.width * 0.2, size.height * 0.7)
      ..lineTo(size.width * 0.4, size.height * 0.7)
      ..lineTo(size.width * 0.4, size.height * 0.4)
      ..lineTo(size.width * 0.6, size.height * 0.4)
      ..lineTo(size.width * 0.6, size.height * 0.1)
      ..lineTo(size.width * 0.8, size.height * 0.1)
      ..lineTo(size.width * 0.8, size.height)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);

    // Labels for Total Rise and Total Run
    canvas.drawLine(Offset(size.width * 0.9, size.height * 0.1), Offset(size.width * 0.9, size.height), linePaint);
    _drawText(canvas, Offset(size.width * 0.95, size.height / 2), "Rise");
    
    canvas.drawLine(Offset(0, size.height + 10), Offset(size.width * 0.8, size.height + 10), linePaint);
    _drawText(canvas, Offset(size.width * 0.4, size.height + 15), "Run");
  }

  void _drawText(Canvas canvas, Offset offset, String text) {
    TextPainter(
      text: TextSpan(text: text, style: const TextStyle(color: Colors.black, fontSize: 10)),
      textDirection: TextDirection.ltr,
    )..layout()..paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TilePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.3)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 1.5;
    var groutPaint = Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 3;

    double tileSize = size.width / 4;

    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 3; j++) {
        Rect r = Rect.fromLTWH(i * tileSize, j * tileSize, tileSize, tileSize);
        canvas.drawRect(r, paint);
        canvas.drawRect(r, borderPaint);
        // Draw "Grout" lines
        canvas.drawRect(r.deflate(1.5), groutPaint);
      }
    }
    
    _drawText(canvas, Offset(tileSize / 2 - 5, -20), "Tile W");
    _drawText(canvas, Offset(-45, tileSize / 2), "Tile L");
  }

  void _drawText(Canvas canvas, Offset offset, String text) {
    TextPainter(
      text: TextSpan(text: text, style: const TextStyle(color: Colors.black, fontSize: 10)),
      textDirection: TextDirection.ltr,
    )..layout()..paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}