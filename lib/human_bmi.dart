import 'package:bmi_calculator/reusable_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HumanBmi extends StatefulWidget {
  final String bmi;
  final String humanBmiCategory;
  final String image;
  final Color bimTextColor;
  const HumanBmi(
      {super.key,
      required this.bmi,
      required this.humanBmiCategory,
      required this.image,
      required this.bimTextColor});

  @override
  State<HumanBmi> createState() => _HumanBmiState();
}

class _HumanBmiState extends State<HumanBmi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Calculation Result",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue[900],
      ),
      backgroundColor: Colors.blue[900],
      body: Padding(
        padding: const EdgeInsets.only(top: 0, left: 8, right: 8, bottom: 8),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50), color: Colors.white),
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Text(
                "Your BMI Value is",
                style: TextStyle(
                    color: Color(0xFF00008B),
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                widget.humanBmiCategory!,
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                widget.bmi,
                style: TextStyle(
                  color: widget.bimTextColor,
                  fontSize: 30,
                ),
              ),
              Image(
                height: 275,
                image: AssetImage(widget.image!),
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "BMI REFERENCE RANGE :-",
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Normal",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "UnderWeight",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "OverWeight",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "Obesity",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "18.5 - 24.9",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "Less than 18.5",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "25.0 - 29.9",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "above 29.0 ",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: ReusableContainer(
                    child: Center(
                        child: Text(
                      "Calculate Again",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                    )),
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                    color: Colors.green),
              )
            ],
          ),
        ),
      ),
    );
  }
}
