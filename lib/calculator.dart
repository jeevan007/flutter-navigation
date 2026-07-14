import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(Calculator());
}

class Calculator extends StatelessWidget {
  Calculator({super.key}) {}

  @override
  Widget build(BuildContext context) {
    String operation = "";
    double result = 0;
    int a = 0;
    int b = 0;
    Color inactive = Color.fromARGB(255, 225, 224, 224);
    Color active = Color.fromARGB(255, 206, 138, 138);
    Color add = inactive;
    Color mul = inactive;
    Color minus = inactive;
    Color div = inactive;
    late final TextEditingController no1Controller = TextEditingController(
      text: '',
    );
    late final TextEditingController no2Controller = TextEditingController(
      text: '',
    );

    return MaterialApp(
      title: "Calculator App",
      home: Scaffold(
        appBar: AppBar(title: Text("Calculator App")),
        body: Center(
          child: Container(
            margin: EdgeInsets.only(top: 200),
            child: Padding(
              padding: EdgeInsets.only(left: 40, right: 40),
              child: Column(
                children: [
                  TextField(
                    controller: no1Controller,
                    style: TextStyle(fontSize: 20),
                    onChanged: (x) => {(x != "") ? a = int.parse(x) : a = 0},
                    decoration: InputDecoration(
                      hintText: "No1",
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                  ),
                  SizedBox(height: 40),
                  TextField(
                    controller: no2Controller,
                    style: TextStyle(fontSize: 20),
                    onChanged: (x) => {(x != "") ? b = int.parse(x) : b = 0},
                    decoration: InputDecoration(
                      hintText: "No2",
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 40),
                  StatefulBuilder(
                    builder: (context, stateSetter) {
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  operation = "+";
                                  stateSetter(() {
                                    div = inactive;
                                    add = active;
                                    minus = inactive;
                                    mul = inactive;
                                    operation;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: add,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                child: Text(
                                  "+",
                                  style: TextStyle(fontSize: 30),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  operation = "-";
                                  stateSetter(() {
                                    operation;
                                    div = inactive;
                                    add = inactive;
                                    minus = active;
                                    mul = inactive;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: minus,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                child: Text(
                                  "-",
                                  style: TextStyle(fontSize: 30),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  operation = "*";
                                  stateSetter(() {
                                    operation;
                                    div = inactive;
                                    add = inactive;
                                    minus = inactive;
                                    mul = active;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: mul,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                child: Text(
                                  "*",
                                  style: TextStyle(fontSize: 30),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  operation = "/";
                                  stateSetter(() {
                                    operation;
                                    div = active;
                                    add = inactive;
                                    minus = inactive;
                                    mul = inactive;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: div,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                child: Text(
                                  "/",
                                  style: TextStyle(fontSize: 30),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 40),
                          ElevatedButton(
                            onPressed: operation.isNotEmpty
                                ? () {
                                    switch (operation) {
                                      case "+":
                                        result = (a + b).toDouble();
                                      case "-":
                                        result = (a - b).toDouble();
                                      case "*":
                                        result = (a * b).toDouble();
                                      case "/":
                                        result = a / b;
                                    }
                                    stateSetter(() {
                                      result;
                                    });
                                  }
                                : null,
                            child: Text(
                              "Calculate",
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                          SizedBox(height: 40),
                          Text(
                            "$result",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
