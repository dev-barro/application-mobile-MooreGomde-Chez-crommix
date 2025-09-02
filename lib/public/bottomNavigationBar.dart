import 'package:aplimoore/public/Pages/CulturePage.dart';
import 'package:aplimoore/public/Pages/HomePage.dart';
import 'package:aplimoore/public/Pages/MessagePage.dart';
import 'package:aplimoore/public/Pages/StudingPage.dart';
import 'package:aplimoore/public/Pages/communautesPage.dart';
import 'package:flutter/material.dart';

class BottonNavigationWidget extends StatefulWidget {
  const BottonNavigationWidget({super.key});

  @override
  _BottonNavigationWidgetState createState() => _BottonNavigationWidgetState();
}

class _BottonNavigationWidgetState extends State<BottonNavigationWidget> {
  int _currentIndex = 0;

  final List<Widget> pages = [
    Homepage(),
    FormationsPage(),
    MessagesPage(),
    CulturePage(),
    CommentPage(),
  ];

  final List<String> titles = [
    "Accueil",
    "Cours de Mooré",
    "Services",
    "Culture",
    "Communautés",
  ];

  void setCurrentIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 15,
        currentIndex: _currentIndex,
        onTap: setCurrentIndex,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Apprendre ',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(
            icon: Icon(Icons.perm_identity),
            label: 'Culture',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Communautés',
          ),
        ],
      ),
    );
  }
}
