import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DragImageScreen(),
    );
  }
}

class DragImageScreen extends StatefulWidget {
  const DragImageScreen({super.key});

  @override
  State<DragImageScreen> createState() => _DragImageScreenState();
}

class _DragImageScreenState extends State<DragImageScreen> {
  double top = 100;
  double left = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: top,
            left: left,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  left += details.delta.dx;
                  top += details.delta.dy;
                });
              },
              child: Image.asset("assets/images/111.png", width: 120),
            ),
          ),
        ],
      ),
    );
  }
}
