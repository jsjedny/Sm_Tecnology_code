import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double size;
  final Color color;
  final String fontFamily;
  final FontWeight fontWeight;
  final TextAlign align;

  const CustomText({
    super.key,
    required this.text,
    required this.size,
    required this.color,
    required this.fontFamily,
    required this.fontWeight,
    this.align = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        color: color,
        fontFamily: fontFamily,
        fontWeight: fontWeight,
      ),
      textAlign: align,
    );
  }
}
