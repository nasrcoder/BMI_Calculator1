import 'package:flutter/material.dart';

class RepeatContainerCode extends StatelessWidget {
  final Color colors;
  final Widget cardWidget;
  final VoidCallback ? onPressed;
  RepeatContainerCode({required this.colors ,
    required this.cardWidget,
    this.onPressed,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsets.all(15),
        child: cardWidget,
        decoration: BoxDecoration(
          color: colors,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
