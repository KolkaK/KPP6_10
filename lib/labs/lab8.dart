import 'package:flutter/material.dart';

// StatelessWidget — створює власний незмінний віджет.
// MaterialApp — оформляє додаток у стилі Material Design(має базові теми, стилі (кнопок і тд), підтримку маршруті, локалізації і тд.) .
// Scaffold — створює структуру сторінки (AppBar, контент, кнопки).

class Lab8 extends StatelessWidget {
  const Lab8({super.key});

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

class CustomBoxMyWidget extends StatelessWidget { // class that extends from StatelessWidget and returns my needed Container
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
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
          border: Border.all(color: Colors.black, width: 5),
      ),
      padding: const EdgeInsets.all(8),
      child: Container(
        width: width,
        height: 100,
        color: color,
        child: Center(
          child: Text(
            text,
            style: const TextStyle(color: Colors.black, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}