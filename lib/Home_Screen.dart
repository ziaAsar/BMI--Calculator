import 'package:bmi_calculator/human_bmi.dart';
import 'package:bmi_calculator/reusable_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int heightslider = 140;
  int humanAge = 20;
  int humanWeight = 45;
  double humanBmiCategory = 0;
  final double underWeight = 18.5;
  final double normalWeight = 24.9;
  final double overWeight = 29.9;
  Color blueColor = Color(0xff033e66);
  Color maleColour = Color(0xff033e66);
  Color femaleColour = Color(0xff033e66);
  Color selectedColor = Color(0xff062840);
  Color backgroundColor = Color(0xFF131145);
  Color bmiTextColor = Colors.red;
  String _bmiCategory = "";
  String image = "assets/icons/normal.png";
  void updateBmiReferenceRange(double bmi) {
    setState(() {
      if (bmi < underWeight) {
        _bmiCategory = "Underweight";
        bmiTextColor = Colors.deepOrange;
        image = "assets/icons/underweight.png";
      } else if (bmi >= underWeight && bmi <= normalWeight) {
        _bmiCategory = "Normal";
        bmiTextColor = Colors.green;
        image = "assets/icons/normal.png";
      } else if (bmi > normalWeight && bmi <= overWeight) {
        _bmiCategory = "Overweight";
        bmiTextColor = Colors.amber;
        image = "assets/icons/overweight.png";
      } else {
        _bmiCategory = "Obese";
        bmiTextColor = Colors.amber;
        image = "assets/icons/obese.png";
      }
    });
  }

  void resetBmi() {
    setState(() {
      heightslider = 140;
      humanAge = 20;
      humanWeight = 45;
    });
  }

  void selectedgender(bool gender) {
    setState(() {
      if (gender) {
        setState(() {
          // maleColour = blueColor;
          // femaleColour = selectedColor;
          maleColour = selectedColor;
          femaleColour = blueColor;
        });
      } else {
        // femaleColour = blueColor;
        // maleColour = selectedColor;
        femaleColour = selectedColor;
        maleColour = blueColor;
      }
    });
  }

  void _increment() {
    setState(() {
      humanAge++;
    });
  }

  void _decrement() {
    setState(() {
      humanAge--;
    });
  }

  void _incrementWeight() {
    setState(() {
      humanWeight++;
    });
  }

  void _decrementWeight() {
    setState(() {
      humanWeight--;
    });
  }

  void bimCalculate() {
    setState(() {
      var heightInMeter = heightslider / 100;
      humanBmiCategory =
          (humanWeight / (heightInMeter * heightInMeter)).toDouble();
      updateBmiReferenceRange(humanBmiCategory);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => HumanBmi(
                    humanBmiCategory: '${humanBmiCategory.toStringAsFixed(2)}',
                    bmi: '${_bmiCategory}',
                    image: '${image}',
                    bimTextColor: bmiTextColor,
                  )));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: Center(
          child: Text(
            "BMI Calculator",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      // backgroundColor: blueColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        selectedgender(true);
                      },
                      child: ReusableContainer(
                        color: maleColour,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                              image: AssetImage(
                                "assets/icons/gender.png",
                              ),
                              height: 80,
                            ),
                            Text(
                              "Male",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 27,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        selectedgender(false);
                      },
                      child: ReusableContainer(
                        color: femaleColour,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image(
                                height: 80,
                                image: AssetImage(
                                  "assets/icons/female.png",
                                )),
                            Text(
                              "Female",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 27,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ReusableContainer(
                color: blueColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                    Text(
                      "${heightslider} Cm",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),
                    Slider(
                      activeColor: Colors.grey,
                      min: 140,
                      max: 200,
                      value: heightslider.toDouble(),
                      onChanged: (double value) {
                        setState(() {
                          heightslider = value.toInt();
                        });
                      },
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableContainer(
                      color: blueColor,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Column(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Age",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 35,
                              ),
                            ),
                            Text(
                              "${humanAge}",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 27,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: _decrement,
                                  child: Image(
                                    height: 25,
                                    image: AssetImage(
                                      "assets/icons/minus.png",
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: _increment,
                                  child: Image(
                                    height: 25,
                                    image: AssetImage(
                                      "assets/icons/plus.png",
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableContainer(
                      color: blueColor,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Column(
                          children: [
                            Text(
                              "Weight",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 27,
                              ),
                            ),
                            Text(
                              "${humanWeight}",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 27,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: _decrementWeight,
                                  child: Image(
                                    height: 25,
                                    image: AssetImage(
                                      "assets/icons/minus.png",
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: _incrementWeight,
                                  child: Image(
                                    height: 25,
                                    image: AssetImage(
                                      "assets/icons/plus.png",
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox(
                height: 50,
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF344955)),
                    onPressed: () {
                      resetBmi();
                    },
                    child: Text(
                      "Reset BMI",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500),
                    )),
              ),
            ),
            InkWell(
              onTap: bimCalculate,
              child: ReusableContainer(
                child: Text(
                  "Calculate BMI",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                color: Colors.green,
                height: 50,
                width: MediaQuery.of(context).size.width,
                // width: double.infinity,
              ),
            ),
            // Text("${humanBmiCategory.toStringAsFixed(2)}"),
            // Text(_bmiCategory),
            // Image(height: 55, image: AssetImage("${image}")),
          ],
        ),
      ),
    );
  }
}
