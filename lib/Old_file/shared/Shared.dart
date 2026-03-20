/*
import 'package:flutter/material.dart';

// ── Color Palette ──────────────────────────────────────────────────────────
const Color kChefBg = Color(0xFFEAF4EA); // mint green background (chef)
const Color kChefCard = Color(0xFFD6EBD6); // slightly darker green card
const Color kChefAccent = Color(0xFF8B5E3C); // warm brown
const Color kChefGreen = Color(0xFF6BAF6B); // medium green accent
const Color kChefText = Color(0xFF3D2B1F); // dark brown text

const Color kUserBg = Color(0xFFFFF8E7); // warm cream background (user)
const Color kUserCard = Color(0xFFFFF0C8); // deeper cream card
const Color kUserAccent = Color(0xFFC8953A); // amber/gold
const Color kUserText = Color(0xFF3D2B1F); // dark brown

// ── Bottom Nav items ────────────────────────────────────────────────────────
class ChefBottomNav extends StatelessWidget {
  final int currentIndex;
  const ChefBottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.home_outlined, 'label': 'Home'},
      {'icon': Icons.location_on_outlined, 'label': 'Location'},
      {'icon': Icons.assignment_outlined, 'label': 'Orders'},
      {'icon': Icons.add_circle_outline, 'label': 'Add Dish'},
      {'icon': Icons.person_outline, 'label': 'Profile'},
    ];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final selected = i == currentIndex;
              return GestureDetector(
                onTap: () {},
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      items[i]['icon'] as IconData,
                      color: selected ? kChefAccent : Colors.grey,
                      size: 24,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[i]['label'] as String,
                      style: TextStyle(
                        fontSize: 10,
                        color: selected ? kChefAccent : Colors.grey,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class UserBottomNav extends StatelessWidget {
  final int currentIndex;
  const UserBottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.home_outlined, 'label': 'Home'},
      {'icon': Icons.location_on_outlined, 'label': 'Location'},
      {'icon': Icons.shopping_cart_outlined, 'label': 'Cart'},
      {'icon': Icons.replay_outlined, 'label': 'Reorder'},
      {'icon': Icons.person_outline, 'label': 'Profile'},
    ];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final selected = i == currentIndex;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    items[i]['icon'] as IconData,
                    color: selected ? kUserAccent : Colors.grey,
                    size: 24,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    items[i]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      color: selected ? kUserAccent : Colors.grey,
                      fontWeight: selected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
*/
