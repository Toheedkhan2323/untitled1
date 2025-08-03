import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:untitled1/components/MyButton.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var userInput="";
  var result='';
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body:SafeArea(child:
      Padding(padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                  Align(alignment: Alignment.bottomRight,

                    child: Text(userInput.toString(),style: TextStyle(
                      color: Colors.white,fontSize: 30
                    ),),
                  ),
                  Text(result.toString(),style: TextStyle(
                  color: Colors.white,fontSize: 30
                  ),)
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Row(
                    children: [
                      Mybutton(color: Color(0xffa5a5a5), title: "AC", onpress: (){
                        userInput='';
                        result='';
                        setState(() {

                        });
                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "+/-", onpress: (){
                        userInput+='+/-';
                        setState(() {

                        });
                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "%", onpress: (){
                        userInput +='%';
                        setState(() {

                        });
                      }),
                      Mybutton(color: Color(0xffffa00a), title: "/", onpress: (){
                        userInput +='/';
                        setState(() {

                        });
                      }),

                    ],
                  ),
                  Row(
                    children: [
                      Mybutton(color: Color(0xffa5a5a5), title: "7", onpress: (){
                       // print('user input before:$userInput');
                        setState(() {
                          userInput+='7';
                        });
                       // print('user input after:$userInput');
                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "8", onpress: (){
                        userInput=userInput +'8';
                        setState(() {

                        });
                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "9", onpress: (){
                        userInput=userInput+"9";
                        setState(() {

                        });
                      }),
                      Mybutton(color: Color(0xffffa00a), title: "x", onpress: (){
                        userInput=userInput+'x';
                        setState(() {

                        });

                      }),

                    ],
                  ),
                  Row(
                    children: [
                      Mybutton(color: Color(0xffa5a5a5), title: "4", onpress: (){
                        userInput=userInput+"4";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "5", onpress: (){
                        userInput=userInput+"5";
                      setState(() {

                      });
                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "6", onpress: (){
                        userInput=userInput+"6";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffffa00a), title: "-", onpress: (){
                        userInput=userInput+"-";
                        setState(() {

                        });

                      }),

                    ],
                  ),
                  Row(
                    children: [
                      Mybutton(color: Color(0xffa5a5a5), title: "1", onpress: (){
                        userInput=userInput+"1";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "2", onpress: (){
                        userInput=userInput+"2";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "3", onpress: (){
                        userInput=userInput+"3";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffffa00a), title: "+", onpress: (){
                        userInput=userInput+"+";
                        setState(() {

                        });

                      }),

                    ],
                  ),
                  Row(
                    children: [
                      Mybutton(color: Color(0xffa5a5a5), title: "0", onpress: (){
                        userInput=userInput+"0";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: ".", onpress: (){
                        userInput=userInput+".";
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffa5a5a5), title: "Dele", onpress: (){
                        userInput =userInput.substring(0,userInput.length -1);
                        setState(() {

                        });

                      }),
                      Mybutton(color: Color(0xffffa00a), title: "=", onpress: (){
                        equalpress();
                        setState(() {

                        });

                      }),

                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ))
    );
  }

  void equalpress(){
    String finslUserInput=userInput;
    finslUserInput =userInput.replaceAll('x', '*');

    Parser p = Parser();
    Expression expression = p.parse(finslUserInput);
    ContextModel contextModel = ContextModel();
    double eval = expression .evaluate(EvaluationType.REAL,
        contextModel);
    result = eval.toString();
  }
  // void equalpress(){
  //   String finalUserInput =userInput;
  //   finalUserInput=userInput.replaceAll('x', '*');
  //   Parser p =Parser();
  //
  //   Expression expression = p .parse( finalUserInput);
  //   ContextModel contextModel =ContextModel();
  //
  //   double eval = expression.evaluate(EvaluationType.REAL, contextModel);
  //   result = eval.toString();
  //
  // }
}

