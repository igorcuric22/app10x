import 'package:flutter/material.dart';
import 'app_drawer.dart'; // Optional, if you have it

void main() {
  runApp(const MaterialApp(
    home: Zada4(),
  ));
}

class Zada4 extends StatefulWidget {
  const Zada4({Key? key}) : super(key: key);

  @override
  State<Zada4> createState() => _Zada4State();
}

class _Zada4State extends State<Zada4> {
  bool _shouldDraw = false;

  void _onDrawButtonPressed() {
    setState(() {
      _shouldDraw = true;
    });
  }

  void _onClearButtonPressed() {
    setState(() {
      _shouldDraw = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zada4 Draw Example'),
      ),
      drawer: AppDrawer(), // Optional
      body: Center(
        child: CustomPaint(
          size: const Size(300, 300),
          painter: _shouldDraw ? MyPainter() : null,
          child: Container(),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              onPressed: _onDrawButtonPressed,
              icon: const Icon(Icons.brush),
              label: const Text('Draw'),
            ),
            ElevatedButton.icon(
              onPressed: _onClearButtonPressed,
              icon: const Icon(Icons.clear),
              label: const Text('Clear'),
            ),
          ],
        ),
      ),
    );
  }
}

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.purple
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 80, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
