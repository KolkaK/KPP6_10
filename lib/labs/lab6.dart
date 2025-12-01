import 'package:flutter/material.dart';

class Lab6 extends StatelessWidget {
  const Lab6({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Перший
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 20, right: 100),
            child: Align(
              alignment: Alignment.topLeft,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 3),
                ),
                padding: const EdgeInsets.all(8),
                child: Container(
                  width: 350,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                  ),
                  child: const Center(
                    child: Text(
                      'Ще не вмерла Україна, і слава, і воля,\nЩе нам, браття молодії, усміхнеться доля.\nЗгинуть наші вороженьки, як роса на сонці,\nЗапануєм і ми, браття, у своїй сторонці.',
                      style: TextStyle(color: Colors.black, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Другий
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 400, right: 100),
            child: Align(
              alignment: Alignment.topLeft,
              child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 3),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    width: 350,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.lightBlue,
                    ),
                    child: const Center(
                      child: Text(
                        'Згинуть наші вороженьки, як роса на сонці,\nЗапануєм і ми, браття, у своїй сторонці!',
                        style: TextStyle(color: Colors.black, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )

              ),
            ),
          ),

          //Третій
          Padding(
            padding: const EdgeInsets.only(bottom: 500, left: 5, right: 20),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black, width: 3),
                ),
                padding: const EdgeInsets.all(8),
                child: Container(
                  width: 550,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                  ),
                  child: const Center(
                    child: Text(
                      'І покажем, що ми, браття, козацького роду!',
                      style: TextStyle(color: Colors.black, fontSize: 14),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
