import 'package:flutter/material.dart';
import '../widgets/colored_square.dart';

class AlternateLayoutScreen extends StatelessWidget {
  const AlternateLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    const double kSquareDimension = 150.0;
    const double kItemSpacing = 10.0;

    final List<Map<String, dynamic>> squareData = [
      {'text': 'UNO', 'color': Colors.yellow, 'textColor': Colors.black},
      {'text': 'DOS', 'color': Colors.blue, 'textColor': Colors.white},
      {'text': 'TRES', 'color': Colors.blue, 'textColor': Colors.white},
      {'text': 'CUATRO', 'color': Colors.yellow, 'textColor': Colors.black},
      {'text': 'CINCO', 'color': Colors.yellow, 'textColor': Colors.black},
      {'text': 'SEIS', 'color': Colors.blue, 'textColor': Colors.white},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(kItemSpacing),
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: kItemSpacing,
              crossAxisSpacing: kItemSpacing,
              childAspectRatio: 1.0,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              
              children: squareData.map((data) {
                return ColoredSquare(
                  size: kSquareDimension,
                  backgroundColor: data['color'] as Color,
                  text: data['text'] as String,
                  textColor: data['textColor'] as Color? ?? Colors.white, 
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}