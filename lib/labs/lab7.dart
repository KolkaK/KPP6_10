import 'package:flutter/material.dart';

class Lab7 extends StatelessWidget{
  const Lab7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Stack(
          children: [
            Container(
              width: 20 + 35 + 65 + 35 + 20,
              height: 20 + 35 + 65 + 35 + 20,
            ),

            Positioned( // 20
              top: 0,
              left: 0,
              child: Container(
                width: 20 + 35 + 65 + 35 + 20,// 20 + 35 from two sides
                height: 20 + 35 + 65 + 35 + 20,
                color: Colors.yellow,
              ),
            ),

            Positioned( // 35
              top: 20,
              left: 20,
              child: Container(
                width: 35 + 65 + 35, // 35 from two sides
                height: 35 + 65 + 35,
                color: Colors.red,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: RichText(
                      text: TextSpan(
                        text: 'Z',
                        style: TextStyle(color: Colors.black, fontSize: 20),
                        children: [
                          TextSpan(text: 'S', style: TextStyle(color: Colors.yellow)),
                          TextSpan(text: 'U link', style: TextStyle(color: Colors.green)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned( // 65
              top: 20 + 35,
              left: 20 + 35,
              child: Container(
                width: 65,
                height: 65,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}