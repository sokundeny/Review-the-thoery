import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GradientButton(text: 'HELLO 1', start: Color(0xff4e7df5), end: Color(0xff0335b6)),
            SizedBox(height: 40),
            GradientButton(text: 'HELLO 2', start: Color(0xff4e7df5), end: Color(0xff0335b6)),
            SizedBox(height: 40),
            GradientButton(text: 'HELLO 3', start: Color(0xff4e7df5), end: Color(0xff0335b6)),
          ],
        ),
      ),
    ),
  );
}

class GradientButton extends StatelessWidget {
  final String text;
  final Color start;
  final Color end;

  const GradientButton({
    super.key,
    required this.text,
    required this.start,
    required this.end
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(colors: [ start, end ])
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 35,
          color: Colors.white,
          decoration: TextDecoration.none
        ),
      ),
    );
  }
}