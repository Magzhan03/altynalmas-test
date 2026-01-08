import 'package:flutter/material.dart';
import 'package:flutter_application/ui/home/home_page.dart';
import 'package:flutter_application/ui/profile/profile_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Список страниц
  final List<Widget> _pages = [
    const HomePage(),
    const Center(child: Text("Сервисы", style: TextStyle(color: Colors.white))),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack сохраняет состояние страниц (скролл не сбивается)
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        unselectedItemColor: Colors.grey,
        selectedItemColor: const Color(0xFFB89352),
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed, // Чтобы иконки не прыгали
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Главная"),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Сервисы"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Профиль"),
        ],
      ),
    );
  }
}