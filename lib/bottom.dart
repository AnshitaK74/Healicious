import 'package:flutter/material.dart';
import 'package:recepie_app/account.dart';
import 'package:recepie_app/ai.dart';
import 'package:recepie_app/challenge.dart';
import 'package:recepie_app/habits.dart';
import 'package:recepie_app/home.dart';

class bottom extends StatefulWidget {
  const bottom({super.key});

  @override
  State<bottom> createState() => _bottomState();
}

class _bottomState extends State<bottom> {

  int selectedIndex = 0;

  final List<Widget> numftabs = [
    home(),
    AI(),
    Challenge(),
    AccountScreen(),
  ];

  void onItemClick(int index){
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔥 FIX HERE
      body: IndexedStack(
        index: selectedIndex,
        children: numftabs,
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // also important
        items: const [

          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'AI'),

          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Challenges'),
          BottomNavigationBarItem(icon: Icon(Icons.account_box), label: 'Account'),

        ],
        currentIndex: selectedIndex,
        selectedItemColor: Colors.black,
        onTap: onItemClick,
      ),
    );
  }
}