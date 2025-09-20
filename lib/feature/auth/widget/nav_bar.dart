import 'package:educational_kids/feature/auth/screen/challenges_screen.dart';
import 'package:educational_kids/feature/auth/screen/home_screen.dart';
import 'package:educational_kids/feature/auth/screen/profile_screen.dart';
import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  final int startIndex;

  const NavBar({super.key, this.startIndex = 0});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.startIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(),
      const ChallengesScreen(),
      const ProfileScreen(),
      // Placeholder for Settings screen
      const Center(
        child: Text("Settings Screen", style: TextStyle(fontSize: 20)),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFBF5F2),
      appBar: _selectedIndex == 0
          ? PreferredSize(
              preferredSize: const Size.fromHeight(80),
              child: SafeArea(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(229, 229, 229, 0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Image(
                      image: AssetImage("assets/Footer.png"),
                      height: 29,
                      width: 332,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            )
          : null,
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromRGBO(229, 229, 229, 0.8),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/Vector-8.png"),
            activeIcon: Image.asset("assets/Vector-4.png"),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/Vector-5.png"),
            activeIcon: Image.asset("assets/Vector-9.png"),
            label: "Challenges",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/Vector-6.png"),
            activeIcon: Image.asset("assets/Vector-10.png"),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/Vector-7.png"),
            activeIcon: Image.asset("assets/Vector-7.png"),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
