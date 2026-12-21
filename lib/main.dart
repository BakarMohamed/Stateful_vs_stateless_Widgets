import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: Text('Dicee'),
          backgroundColor: Colors.red,
        ),
        body: DicePage(),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {
   

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
int LeftDiceNumber = 2;
   @override
  Widget build(BuildContext context) {
    return Center (
      child:
     Row(
      
      children: <Widget>[
        Expanded(
          child:TextButton(
            onPressed:() {
              setState(() {
                LeftDiceNumber = 6;
                print('diceNumber = $LeftDiceNumber');
              });
            },
          
           child:Image.asset('images/dice$LeftDiceNumber.png'),
          ),
          


        ),
        Expanded(
          child:TextButton(
            onPressed:() {
              print('Right Button got pressed ');
            },
          
          
          child:Image.asset('images/dice1.png'),
          ),
        ),
        
      ]
    ),
    );
  }
}




