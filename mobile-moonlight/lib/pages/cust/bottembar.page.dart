import 'package:afterhours/pages/cust/reservationhistory.dart';
import 'package:flutter/material.dart';
import 'homepage.dart'; 
import 'history_order.pages.dart'; 
import 'profile.page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    HistoryOrderPage(),
    ReservationHistoryPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF2C1A10), // Cokelat Gelap (Dark Mocha)
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 10,
              offset: Offset(0, -2),
            )
          ]
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
                _buildNavItem(1, Icons.history, Icons.history, 'Orders'), // Ikon history
                _buildNavItem(2, Icons.event_seat_outlined, Icons.event_seat, 'Reservations'),
                _buildNavItem(3, Icons.person_outline, Icons.person, 'Account'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData iconOutlined, IconData iconFilled, String label) {
    bool isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: isActive 
            ? const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0) 
            : const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF5C3A21) : Colors.transparent, 
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            AnimatedScale(
              scale: isActive ? 1.2 : 1.0, 
              duration: const Duration(milliseconds: 300),
              child: Icon(
                isActive ? iconFilled : iconOutlined,
                color: isActive ? const Color(0xFFF5E6D3) : Colors.white70,
                size: 24,
              ),
            ),
            if (isActive) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFF5E6D3),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}