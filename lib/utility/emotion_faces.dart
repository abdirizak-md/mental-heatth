import 'package:flutter/material.dart';

class EmotionFaces extends StatelessWidget {
  final String emotionFace;
  final String feelName;
  const EmotionFaces({
    super.key,
    required this.emotionFace,
    required this.feelName,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.lightBlue.shade800,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.all(16),
          child: Text(emotionFace, style: TextStyle(fontSize: 24)),
        ),
        SizedBox(height: 5),
        Text(feelName, style: TextStyle(color: Colors.white)),
      ],
    );
  }
}
