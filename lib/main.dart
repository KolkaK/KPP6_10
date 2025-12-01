// import 'package:flutter/material.dart';
//
// void main() => runApp(MyApp());
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       theme: ThemeData(
//         primaryColor: Colors.orange
//       ),
//
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text("My App", style: TextStyle(color: Colors.white),),
//           backgroundColor: Colors.orange,
//           centerTitle: true,
//         ),
//
//         body: Center(
//           child: Text("Hello", style: TextStyle(
//             fontSize: 25,
//             color: Colors.blue,
//             fontFamily: "FuturicFont",
//           ),
//         ),
//         ),
//         floatingActionButton: FloatingActionButton(
//           child: Text("Press Me"),
//           backgroundColor: Colors.orange,
//           onPressed: () => print("clicked"),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'labs/lab6.dart';
import 'labs/lab7.dart';
import 'labs/lab8.dart';
import 'labs/lab9.dart';
import 'labs/lab10.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Labs',
      theme: ThemeData(primarySwatch: Colors.orange),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/lab6': (context) => const Lab6(),
        '/lab7': (context) => const Lab7(),
        '/lab8': (context) => const Lab8(),
        '/lab9': (context) => const Lab9(),
        '/lab10': (context) => const Lab10(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Labs list')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/lab6'),
              child: const Text("Lab 6")),
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/lab7'),
              child: const Text("Lab 7")),
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/lab8'),
              child: const Text("Lab 8")),
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/lab9'),
              child: const Text("Lab 9")),
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/lab10'),
              child: const Text("Lab 10")),
        ],
      ),
    );
  }
}