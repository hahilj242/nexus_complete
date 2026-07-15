import 'package:flutter/material.dart';

class PictionaryScreen extends StatefulWidget {
  const PictionaryScreen({Key? key}) : super(key: key);

  @override
  State<PictionaryScreen> createState() => _PictionaryScreenState();
}

class _PictionaryScreenState extends State<PictionaryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pictionary - ስሕተት ጫወታ'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.brush, size: 80, color: Colors.pink),
            const SizedBox(height: 20),
            const Text(
              'ይህ ይሳሉ:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'ፍቅር',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pink, width: 2),
                color: Colors.white,
              ),
              child: CustomPaint(
                painter: DrawingPainter(),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send),
              label: const Text('ይላኩ'),
            ),
          ],
        ),
      ),
    );
  }
}

class DrawingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Drawing implementation
  }

  @override
  bool shouldRepaint(DrawingPainter oldDelegate) => true;
}
