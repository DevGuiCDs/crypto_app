import 'package:flutter/material.dart';

import '../../../home/presentation/pages/home_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() =>
      _MainNavigationPageState();
}

class _MainNavigationPageState
    extends State<MainNavigationPage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomePage(),

    const Center(
      child: Text(
        'Mercados',
        style: TextStyle(color: Colors.white),
      ),
    ),

    const Center(
      child: Text(
        'Carteira',
        style: TextStyle(color: Colors.white),
      ),
    ),

    const Center(
      child: Text(
        'Favoritos',
        style: TextStyle(color: Colors.white),
      ),
    ),

    const Center(
      child: Text(
        'Perfil',
        style: TextStyle(color: Colors.white),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Mercados',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Carteira',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Favoritos',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}