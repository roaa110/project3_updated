import 'package:flutter/material.dart';
import '../classes/colors.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar(
      {required this.activeIndex, required this.onTap, super.key});

  final int activeIndex;
  final ValueChanged<int> onTap;

  static final _items = [
    ('assets/images/home.png', 'Home'),
    (Icons.location_on_outlined, 'Location'),
    ('assets/images/Shop.png', 'Cart'),
    (Icons.replay_rounded, 'Reorder'),
    (Icons.person_outline_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.navColor,
        border:
            Border(top: BorderSide(color: AppColors.borderColor, width: 0.5)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_items.length, (i) {
            final item = _items[i];
            final isActive = i == activeIndex;
            final color = isActive ? AppColors.darkBrown : AppColors.fadedBrown;

            return GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  item.$1 is IconData
                      ? Icon(
                          item.$1 as IconData,
                          color: color,
                          size: 28,
                        )
                      : Image.asset(
                          item.$1 as String,
                          width: 28,
                          height: 28,
                          color: color,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.error_outline, size: 28),
                        ),
                  const SizedBox(height: 4),
                  Text(
                    item.$2,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                          isActive ? FontWeight.bold : FontWeight.normal,
                      color: color,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
