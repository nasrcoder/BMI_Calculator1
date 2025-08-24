import 'dart:math';
import 'main.dart';

class CalculatorBrain {
      CalculatorBrain({
        required this.height ,
        required this.weight ,
      });
  final int height;
  final int weight;
  late double _bmi;

  String calculateBmi(){
    _bmi = weight / pow(height / 100, 2);
    return _bmi.toStringAsFixed(1);
  }

  String getResult(){
    if (_bmi >= 25) {
      return 'OverWeight';
    } else if (_bmi > 18.5) {
      return 'Normal';
    } else {
      return 'UnderWeight';
    }
  }

  String getInterpretation(){
    if (_bmi >= 25){
      return 'You have higher than Normal body weight. Try to exercise.';
    } else if (_bmi >= 18.5){
      return 'You have Normal body weight. Good job!';
    } else {
      return 'Your have a lower than Normal body weight. You can eat a bit more.';
    }
  }
}