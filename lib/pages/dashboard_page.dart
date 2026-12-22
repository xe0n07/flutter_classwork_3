import 'package:classwork_3/pages/area_of_circle.dart';
import 'package:classwork_3/pages/arithmetic_page.dart';
import 'package:classwork_3/pages/simple_interest_page.dart';
import 'package:classwork_3/pages/student_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard2Page extends StatefulWidget {
  const Dashboard2Page({super.key});

  @override
  State<Dashboard2Page> createState() => _Dashboard2PageState();
}

class _Dashboard2PageState extends State<Dashboard2Page> {
  int _selectedIndex = 0;

  final List<Widget> lstBottomScreen = const [
    AreaOfCircle(),
    ArithmeticPage(),
    SimpleInterestPage(),
    StudentDetailsPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blueAccent,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle),
            label: 'Circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calculate',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'Percent',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Desccription',
          ),
        ],
      ),
    );
  }
}