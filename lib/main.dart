import 'package:flutter/material.dart';

// void main() {
//   runApp(const Calculator());
// }
// or
void main() => runApp(Calculator());

class Calculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorBase(), 
   );
  }
}

class CalculatorBase extends StatefulWidget {
  @override
  State<CalculatorBase> createState() => _CalculatorBaseState();
}

class _CalculatorBaseState extends State<CalculatorBase> {

  Widget CalcButton(String btntxt, Color btncol, Color txtcol) {
    return Container(
      child: ElevatedButton(
        onPressed: (){
          // todo: add function for button press
        },
        shape: CircleBorder(),
        child: Text(
          btntxt, 
          style: TextStyle(
            fontSize: 35, 
            color: txtcol
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      appBar: AppBar(
        title: Text('Calculator. Made with love by rokari', 
        textAlign: TextAlign.center,
        ), 
        backgroundColor: Colors.blueGrey,),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Text(
                    '0', 
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 100,
                      fontStyle: FontStyle.italic,
                      
                      ),
                    ),
                  ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalcButton('AC', Colors.grey, Colors.black)
              ],
            )
          ],
        ),
        )
    );
  }
}