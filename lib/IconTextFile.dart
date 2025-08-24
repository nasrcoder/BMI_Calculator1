import 'package:bmi_calculator/ConstantFile.dart';
import 'package:flutter/material.dart';

class RepeatTextandIcon extends StatelessWidget {
  final IconData iconData;
  final String label;
  const RepeatTextandIcon({
    required this.iconData ,
    required this.label,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(iconData,
          size: 85,),
        SizedBox(height: 15,),
        Text(label,
          style: kLableStyle,),
      ],
    );
  }
}