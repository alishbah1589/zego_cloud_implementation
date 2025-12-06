import 'package:flutter/material.dart';
import 'package:flutter_chatter_hub/features/chats/screen/chats_screen.dart';
import 'package:flutter_chatter_hub/features/contacts/screen/contacts_screen.dart';

import 'package:flutter_chatter_hub/features/status/screen/status_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // 3 screens for bottom navigation
  final screens = [
     ChatsScreen(),
     StatusScreen(),
    ContactsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        backgroundColor: Color(0xFFF48BB8),
        selectedItemColor: Color.fromARGB(255, 146, 33, 70),
        unselectedItemColor: Color.fromARGB(255, 96, 96, 96),
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Chats",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.update),
            label: "Status",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'Contacts', 
          ),
        ],
      ),
    );
  }
}
