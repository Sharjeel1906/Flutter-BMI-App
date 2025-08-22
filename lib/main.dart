import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MyHomePage(title: 'BMI Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wt_controller = TextEditingController();
  var ht_controller1 = TextEditingController();
  var ht_controller2 = TextEditingController();
  var result;
  var bgcolor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        color: bgcolor,
        child: Center(
          child: Container(
            width: 300,
            //color: Colors.teal.shade600,
            child: Column(
              children: [
                SizedBox(height: 30),
                Text(
                  "BMI ",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: wt_controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text(
                      "Entre weight in kg ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    prefixIcon: Icon(Icons.accessibility),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: ht_controller1,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text(
                      "Entre height in inches ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: ht_controller2,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text(
                      "Entre height in feets ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    var wt = wt_controller.text.toString();
                    var inc = ht_controller1.text.toString();
                    var feet = ht_controller2.text.toString();
                    if (wt != "" && inc != "" && feet != "") {
                      var iwt = int.parse(wt);
                      var iinch = int.parse(inc);
                      var ifeet = int.parse(feet);
                      var tinc = (ifeet * 12) + iinch;
                      var tcm = tinc * 2.54;
                      var tm = tcm / 100;
                      var bmi = (iwt) / (tm * tm);
                      var msg;
                      if (bmi > 25) {
                        bgcolor = Colors.orange.shade400;
                        msg = "You are Overweight !!";
                      } else if (bmi < 18) {
                        bgcolor = Colors.red.shade200;
                        msg = "You are Underweight !!";
                      } else {
                        bgcolor = Colors.green.shade200;
                        msg = "You are Healthy !!";
                      }
                      setState(() {
                        result =
                            "$msg\nYour Bmi is:  ${bmi.toStringAsFixed(2)}";
                      });
                    } else {
                      setState(() {
                        result = "Please fill up all the feilds first!!";
                      });
                    }
                  },
                  child: Text("Calculate"),
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                      Colors.teal.shade300,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  result,
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
