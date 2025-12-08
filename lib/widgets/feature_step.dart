import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

enum ArrowDirection { left, right }

class CurvedArrow extends StatelessWidget {
  final ArrowDirection direction;

  const CurvedArrow({super.key, required this.direction});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(140, 70), // same size for both directions
      painter: _CurvedArrowPainter(direction),
    );
  }
}

class _CurvedArrowPainter extends CustomPainter {
  final ArrowDirection direction;

  _CurvedArrowPainter(this.direction);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFF2A800)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    if (direction == ArrowDirection.right) {
      // Right arrow (curved downward)
      path.moveTo(0, size.height * 0.2);
      path.quadraticBezierTo(
        size.width * 0.6,
        size.height * 1.1, // curve down
        size.width,
        size.height * 0.7,
      );
    } else {
      // Left arrow (curved downward)
      path.moveTo(size.width, size.height * 0.2);
      path.quadraticBezierTo(
        size.width * 0.4,
        size.height * 1.1, // curve down
        0,
        size.height * 0.7,
      );
    }

    canvas.drawPath(path, paint);

    // Arrowhead
    final arrowPaint = Paint()
      ..color = const Color(0xFFF2A800)
      ..style = PaintingStyle.fill;

    Path head = Path();

    if (direction == ArrowDirection.right) {
      head.moveTo(size.width, size.height * 0.7);
      head.lineTo(size.width - 14, size.height * 0.55);
      head.lineTo(size.width - 14, size.height * 0.85);
    } else {
      head.moveTo(0, size.height * 0.7);
      head.lineTo(14, size.height * 0.55);
      head.lineTo(14, size.height * 0.85);
    }

    canvas.drawPath(head, arrowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FeatureStep extends StatelessWidget {
  final String imagePath;
  final String title;
  final String body;
  final ArrowDirection arrowDirection;

  const FeatureStep({
    super.key,
    required this.imagePath,
    required this.title,
    required this.body,
    this.arrowDirection = ArrowDirection.left,
  });

  @override
  Widget build(BuildContext context) {
    // Layout: if arrowDirection == left, image on right; else image on left
    final isLeft = arrowDirection == ArrowDirection.left;
    final circle = _circleImage();
    final text = _textBlock(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        // final width = constraints.maxWidth;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!isLeft) ...[
              Expanded(flex: 5, child: circle),
              const SizedBox(width: 24),
              Expanded(flex: 6, child: text),
            ] else ...[
              Expanded(flex: 6, child: text),
              const SizedBox(width: 24),
              Expanded(flex: 5, child: circle),
            ],
          ],
        );
      },
    );
  }

  Widget _circleImage() {
    const arrowColor = Color(0xFFF2A800);
    const thickness = 8.0;
    const length = 90.0; // horizontal + vertical leg size

    final isRight = arrowDirection == ArrowDirection.right;
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background faint circle
        Align(
          alignment: arrowDirection == ArrowDirection.right
              ? Alignment.centerLeft
              : Alignment.centerRight,
          child: Container(
            width: 220,
            height: 200,
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: Colors.blueGrey.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // Main image
        ClipOval(
          child: Image.asset(
            imagePath,
            width: 200,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),

        // Yellow Arrow
        Positioned(
          right: isRight ? 0 : null,
          left: isRight ? null : 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Horizontal bar
              Container(
                width: length,
                height: thickness,
                decoration: BoxDecoration(
                  color: arrowColor,
                  // borderRadius: BorderRadius.circular(6),
                ),
              ),

              // Vertical bar (goes down)
              Container(
                width: thickness,
                height: 30,
                margin: EdgeInsets.fromLTRB(0, 0, 83, 0),
                decoration: BoxDecoration(
                  color: arrowColor,
                  // borderRadius: BorderRadius.circular(6),
                ),
              ),

              // Round arrow head
              // SizedBox(
              //   width: 24,
              //   height: 24,
              //   child: Icon(
              //     isRight ? Icons.arrow_forward : Icons.arrow_back,
              //     color: Colors.white,
              //     size: 12,
              //   ),
              // ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _textBlock(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: const TextStyle(
            // fontFamily: 'SourceCodePro',
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 300,
          child: Text(
            body,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF2A800),
          ),
          child: const Text('Learn More'),
        ),
      ],
    );
  }
}
