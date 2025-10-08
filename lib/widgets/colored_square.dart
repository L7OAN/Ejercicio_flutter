import 'package:flutter/material.dart';

class ColoredSquare extends StatelessWidget {
  final Color backgroundColor;
  final String text;
  final Color textColor;
  final double size; 

  const ColoredSquare({
    super.key,
    required this.backgroundColor,
    required this.text,
    this.textColor = Colors.white,
    this.size = 150.0, 
  });

  @override
  Widget build(BuildContext context) {
    
    return SizedBox(
      width: size,
      height: size,
      child: Container(
        color: backgroundColor,
        padding: const EdgeInsets.all(8.0),
        alignment: Alignment.topLeft,
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}