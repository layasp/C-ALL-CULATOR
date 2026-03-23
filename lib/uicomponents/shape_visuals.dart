import 'package:flutter/material.dart';
import 'dart:math';

class ShapeVisual extends StatelessWidget {
  final String shapeType;
  const ShapeVisual({super.key, required this.shapeType});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: 150,
      padding: const EdgeInsets.all(10),
      child: CustomPaint(
        painter: _getPainter(shapeType),
      ),
    );
  }

  CustomPainter _getPainter(String shape) {
    switch (shape) {
      case 'Rectangle': return _RectanglePainter();
      case 'Triangle': return _TrianglePainter();
      case 'Circle': return _CirclePainter();
      case 'Trapezoid': return _TrapezoidPainter();
      case 'Sector': return _SectorPainter();
      case 'Ellipse': return _EllipsePainter();
      case 'Parallelogram': return _ParallelogramPainter();
      default: return _RectanglePainter(); // Fallback
    }
  }
}

// Helper methods for labeled drawing (Reusable across painters)
void _drawText(Canvas canvas, Offset offset, String text) {
  TextPainter(
    text: TextSpan(text: text, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
    textDirection: TextDirection.ltr,
  )..layout()..paint(canvas, offset);
}

// --- Specific Painters ---

class _RectanglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    
    RRect rect = RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, size.height * 0.7), const Radius.circular(5));
    canvas.drawRRect(rect, paint);
    canvas.drawRRect(rect, borderPaint);

    _drawText(canvas, Offset(size.width / 2 - 5, -20), "w");
    _drawText(canvas, Offset(-20, size.height * 0.3), "l");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    var dottedPaint = Paint()..color = Colors.black45..style = PaintingStyle.stroke..strokeWidth = 1;

    var path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..close();
    
    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);

    // Height Line
    canvas.drawLine(Offset(size.width / 2, 0), Offset(size.width / 2, size.height), dottedPaint);

    _drawText(canvas, Offset(size.width / 2 + 5, size.height / 2), "h");
    _drawText(canvas, Offset(size.width / 2 - 5, size.height + 5), "b");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    var centerPoint = Offset(size.width / 2, size.height / 2);
    double radius = min(size.width / 2, size.height / 2);

    canvas.drawCircle(centerPoint, radius, paint);
    canvas.drawCircle(centerPoint, radius, borderPaint);

    // Radius line
    canvas.drawLine(centerPoint, Offset(size.width / 2 + radius, size.height / 2), Paint()..color = Colors.black..strokeWidth = 1);

    _drawText(canvas, Offset(size.width / 2 + radius / 2, size.height / 2 - 15), "r");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TrapezoidPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    var dottedPaint = Paint()..color = Colors.black45..style = PaintingStyle.stroke..strokeWidth = 1;

    var path = Path()
      ..moveTo(size.width * 0.25, 0)
      ..lineTo(size.width * 0.75, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);

    // Height dotted line
    canvas.drawLine(Offset(size.width * 0.25, 0), Offset(size.width * 0.25, size.height), dottedPaint);

    _drawText(canvas, Offset(size.width * 0.5 - 5, -20), "a");
    _drawText(canvas, Offset(size.width * 0.5 - 5, size.height + 5), "b");
    _drawText(canvas, Offset(size.width * 0.25 - 20, size.height / 2), "h");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SectorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    
    var center = Offset(0, size.height);
    var rect = Rect.fromCircle(center: center, radius: size.width * 0.8);

    canvas.drawArc(rect, -pi / 2, pi / 3, true, paint);
    canvas.drawArc(rect, -pi / 2, pi / 3, true, borderPaint);

    _drawText(canvas, Offset(size.width * 0.4, size.height * 0.5), "r");
    _drawText(canvas, Offset(15, size.height - 40), "θ");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EllipsePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    
    var rect = Rect.fromLTWH(0, size.height * 0.2, size.width, size.height * 0.6);
    canvas.drawOval(rect, paint);
    canvas.drawOval(rect, borderPaint);

    // Axis lines
    var center = Offset(size.width / 2, size.height / 2);
    canvas.drawLine(center, Offset(size.width, size.height / 2), Paint()..color = Colors.black);
    canvas.drawLine(center, Offset(size.width / 2, size.height * 0.2), Paint()..color = Colors.black);

    _drawText(canvas, Offset(size.width * 0.75, size.height / 2 - 20), "a");
    _drawText(canvas, Offset(size.width / 2 + 5, size.height * 0.25), "b");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ParallelogramPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
    var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    var dottedPaint = Paint()..color = Colors.black45..style = PaintingStyle.stroke..strokeWidth = 1;

    var path = Path()
      ..moveTo(size.width * 0.2, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width * 0.8, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);

    // Height line
    canvas.drawLine(Offset(size.width * 0.2, 0), Offset(size.width * 0.2, size.height), dottedPaint);

    _drawText(canvas, Offset(size.width / 2, size.height + 5), "b");
    _drawText(canvas, Offset(size.width * 0.2 - 20, size.height / 2), "h");
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// class _SpherePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
//     var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
//     var center = Offset(size.width / 2, size.height / 2);
//     double radius = size.width / 2;

//     canvas.drawCircle(center, radius, paint);
//     canvas.drawCircle(center, radius, borderPaint);

//     // Depth Ellipse (to show it's a sphere, not a circle)
//     canvas.drawOval(Rect.fromLTRB(0, size.height * 0.4, size.width, size.height * 0.6), borderPaint);
    
//     // Radius line
//     canvas.drawLine(center, Offset(size.width, size.height / 2), Paint()..color = Colors.black);
//     _drawText(canvas, Offset(size.width * 0.7, size.height / 2 - 20), "r");
//   }
//   @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }

// class _ConePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     var paint = Paint()..color = Colors.teal.withOpacity(0.5)..style = PaintingStyle.fill;
//     var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;

//     var path = Path()
//       ..moveTo(size.width / 2, 0)
//       ..lineTo(0, size.height * 0.8)
//       ..quadraticBezierTo(size.width / 2, size.height, size.width, size.height * 0.8)
//       ..close();

//     canvas.drawPath(path, paint);
//     canvas.drawPath(path, borderPaint);

//     // Height and Radius labels
//     canvas.drawLine(Offset(size.width / 2, 0), Offset(size.width / 2, size.height * 0.8), Paint()..strokeWidth = 1);
//     _drawText(canvas, Offset(size.width / 2 + 5, size.height * 0.4), "h");
//     _drawText(canvas, Offset(size.width * 0.7, size.height * 0.85), "r");
//   }
//   @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }

// class _TubePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     var borderPaint = Paint()..color = Colors.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    
//     // Outer and Inner circles
//     canvas.drawOval(Rect.fromLTWH(0, 0, size.width, size.height * 0.3), borderPaint);
//     canvas.drawOval(Rect.fromLTWH(size.width * 0.2, size.height * 0.05, size.width * 0.6, size.height * 0.2), borderPaint);
    
//     // Bottom
//     canvas.drawArc(Rect.fromLTWH(0, size.height * 0.7, size.width, size.height * 0.3), 0, pi, false, borderPaint);
    
//     // Vertical Walls
//     canvas.drawLine(const Offset(0, size.height * 0.15), Offset(0, size.height * 0.85), borderPaint);
//     canvas.drawLine(Offset(size.width, size.height * 0.15), Offset(size.width, size.height * 0.85), borderPaint);

//     _drawText(canvas, Offset(size.width * 0.8, -5), "R");
//     _drawText(canvas, Offset(size.width * 0.5, 10), "r");
//     _drawText(canvas, Offset(size.width + 5, size.height * 0.5), "h");
//   }
//   @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
