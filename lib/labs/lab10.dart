import 'package:flutter/material.dart';

class Lab10 extends StatelessWidget {
  const Lab10({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CarListScreen(),
    );
  }
}

class Car {
  final String name;
  final String description;
  final String imagePath;

  Car({
    required this.name,
    required this.description,
    required this.imagePath,
  });
}

class CarListScreen extends StatefulWidget {
  const CarListScreen({super.key});

  @override
  State<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  int? selectedIndex;

  final List<Car> cars = [
    Car(
      name: "Spider Bomber's Car",
      description: "Електрокар преміум класу, 670 к.с.",
      imagePath: "images/spiderbomber_car.jpg",
    ),
    Car(
      name: "Batman's Car",
      description: "Спортивний седан із двигуном 3.0 Twin Turbo.",
      imagePath: "images/batman_car.jpg",
    ),
    Car(
      name: "Superman's Car",
      description: "Комфортний бізнес-седан із повним приводом.",
      imagePath: "images/superman_car.jpg",
    ),
    Car(
      name: "Magical Girl's Car",
      description: "Позашляховик преміум класу.",
      imagePath: "images/magical_girl_car.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Auto models'),),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          final car = cars[index];
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? Colors.lightBlue.shade100 : Colors.white,
                border: Border.all(
                  color: isSelected ? Colors.blue : Colors.grey.shade400,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: Image.asset(
                  car.imagePath,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
                title: Text(car.name, style: const TextStyle(fontWeight: FontWeight.bold),),
                subtitle: Text(car.description),
              )
            ),
          );
        }
       ),
    );
  }
}