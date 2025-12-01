import 'package:flutter/material.dart';

// StatefulWidget — може змінюватися під час роботи (динамічний).

class Lab9 extends StatelessWidget {
  const Lab9({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Перший
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 20, right: 100),
            child: Align(
                alignment: Alignment.topLeft,
                child: CustomBoxMyWidget(
                    text: 'Ще не вмерла Україна, і слава, і воля,\nЩе нам, браття молодії, усміхнеться доля.\nЗгинуть наші вороженьки, як роса на сонці,\nЗапануєм і ми, браття, у своїй сторонці.',
                    color: Colors.yellow,
                    width: 350
                )
            ),
          ),

          // Другий
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 400, right: 100),
            child: Align(
                alignment: Alignment.topLeft,
                child: CustomBoxMyWidget(
                    text: 'Згинуть наші вороженьки, як роса на сонці,\nЗапануєм і ми, браття, у своїй сторонці!',
                    color: Colors.lightBlue,
                    width: 350
                )
            ),
          ),

          //Третій
          Padding(
            padding: const EdgeInsets.only(bottom: 500, left: 5, right: 20),
            child: Align(
                alignment: Alignment.bottomRight,
                child: CustomBoxMyWidget(
                    text: 'І покажем, що ми, браття, козацького роду!',
                    color: Colors.white,
                    width: 550
                )
            ),
          ),
        ],
      ),
    );
  }
}

class CustomBoxMyWidget extends StatefulWidget { // class that extends from StatelessWidget and returns my needed Container
  final String text;
  final Color color;
  final double width;

  const CustomBoxMyWidget({
    super.key,
    required this.text,
    required this.color,
    required this.width,
  });

  @override
  State<CustomBoxMyWidget> createState() => _CustomBoxWidgetState();
}

class _CustomBoxWidgetState extends State<CustomBoxMyWidget>{
  bool isClicked = false; // just for exemple

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() { // set state is invoking or something
          isClicked = !isClicked;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: widget.width,
        height: 100,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isClicked ? Colors.black : Colors.white,
          border: Border.all(color: Colors.black, width: 5),
        ),
        child: Container(
          color: widget.color,
          child: Center(
            child: Text(
              widget.text,
              style: TextStyle(
                color: isClicked ? Colors.red : Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}