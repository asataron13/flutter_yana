import 'package:flutter/material.dart';

void main() {
  dartFundamentals();
  runApp( MyApp());
}

void dartFundamentals() {
  int age = 20;
  double grade = 89.5;
  String name = "Dwightguapo";
  bool isStudent = true;

  List<String> subjects = ["Filipino", "Reces", "Paniudto"];
  Map<String, int> scores = {"Math": 75, "Reces": 75, "Paniudto": 75};

  for (int i = 1; i <= 5; i++) {
    print("For Loop: $i");
  }

  int x = 1;
  while (x <= 5) {
    print("While Loop: $x");
    x++;
  }

  final Skwelahan = "Mater Dei College";
  const pi = 3.1416;

  print("Name: $name, Age: $age, Grade: $grade, Is Student: $isStudent");
  print("Subjects: $subjects");
  print("Scores: $scores");
  print("School: $Skwelahan, Pi: $pi");
}

// part 3
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PrelimApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PrelimApp extends StatefulWidget {
  @override
  _PrelimAppState createState() => _PrelimAppState();
}

class _PrelimAppState extends State<PrelimApp> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    Center(child: Text("Steps on how to setup Flutter/Dart and create a new project")),
    Center(child: Text("Settings Page")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: const Color.fromARGB(255, 47, 172, 74),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _pages[_selectedIndex],
            SizedBox(height: 20),
            Text(
              "Difference: Flutter is the framework, Dart is the programming language.",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.green,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}