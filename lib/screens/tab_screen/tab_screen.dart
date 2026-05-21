import 'package:flutter/material.dart';
import 'package:instructions/screens/home_screen/home_screen.dart';
import 'package:instructions/screens/important_disease_screen/important_disease_screen.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({super.key});

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  int index = 0;

  void _onChangedValue(int value) {
    setState(() {
      index = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: _onChangedValue,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          const BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: "Important",
          ),
        ],
      ),
      body: IndexedStack(
        index: index,
        children: [const HomeScreen(), const ImportantDiseaseScreen()],
      ),
    );
  }
}
