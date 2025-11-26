import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF7A4A21), // warna coklat sesuai Figma
        borderRadius: BorderRadius.only(
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(
            icon: Icons.restaurant_menu,
            index: 0,
          ),
          _navItem(
            icon: Icons.home_filled,
            index: 1,
          ),
          _navItem(
            icon: Icons.settings,
            index: 2,
          ),
        ],
      ),
    );
  }

  Widget _navItem({required IconData icon, required int index}) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Icon(
        icon,
        size: 30,
        color: currentIndex == index ? Colors.white : Colors.white70,
      ),
    );
  }
}