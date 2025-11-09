import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:uissf/home.dart';
class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    const Center(child: Text("Search Screen", style: TextStyle(fontSize: 24))),
    const Center(child: Text("Chat Screen", style: TextStyle(fontSize: 24))),
    const Center(child: Text("Feed Screen", style: TextStyle(fontSize: 24))),
    const Center(child: Text("Profile Screen", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [
          _screens[_currentIndex], 
          Positioned(
              bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 120,
              decoration: const BoxDecoration(
                  color: Colors.white,
                 
                ),
              ),
          ),
          Positioned(
            bottom: 35, 
            left: 16,
            right: 16,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF006C5F), Color(0xFF007C70)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Expanded(
                    child: Text(
                      "Support the ONE DROP FUTURE INDIA Campaign 2025",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        height: 60,
        color: Colors.teal,
        backgroundColor: Colors.white,
        items: const [
          CurvedNavigationBarItem(
            child: Icon(Icons.home_outlined, size: 30, color: Colors.white),
            label: 'Home',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.currency_bitcoin, size: 30, color: Colors.white),
            label: 'Transactions',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.history_outlined, size: 30, color: Colors.white),
            label: 'My History',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.newspaper, size: 30, color: Colors.white),
            label: 'Top Report',
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
