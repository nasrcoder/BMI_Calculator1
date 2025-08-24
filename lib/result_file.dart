import 'package:bmi_calculator/ConstantFile.dart';
import 'package:bmi_calculator/ContainerFile.dart';
import 'package:bmi_calculator/input_page.dart';
import 'package:flutter/material.dart';

class  ResultScreen extends StatelessWidget {
  final String gender1;
  String bmiResult;
  String resultText;
  String interpretation;
  ResultScreen({
    required this.gender1,
    required this.bmiResult,
    required this.resultText,
    required this.interpretation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('BMI Result')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Center(child: Text('Your Result', style: kTitleStyleS2)),
          ),
          Center(
            child: Text(
              'This is for ${gender1.toString().split('.').last.toUpperCase()}',
              style: kGender1Style,
            ),
          ),
          Expanded(
            flex: 5,
            child: RepeatContainerCode(
              colors: activeColor,
              cardWidget: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(resultText.toUpperCase(), style: kResultText),
                  Text(bmiResult, style: kBmiTextStyle),
                  Text(
                    interpretation,
                    style: kBodyTextStyle,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InputPage()),
                );
              },
              child: Container(
                color: Color(0xffeb1555),
                margin: EdgeInsets.only(top: 10),
                width: double.infinity,
                height: 50,
                child: Center(
                  child: Text('ReCalculate', style: kLargeButtonStyle),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
