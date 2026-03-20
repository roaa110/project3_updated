/*

import 'package:flutter/material.dart';
import '../shared/Shared.dart';

class ChefNotificationsPage extends StatelessWidget {
  const ChefNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      _NotificationItem(
        icon: Icons.notifications_outlined,
        title: 'New Order',
        subtitle: 'New Order from Heba Emad for\nStuffed Grap Leaves (JOD ).',
        timeAgo: '3 min ago',
        isRead: false,
      ),
      _NotificationItem(
        icon: Icons.check_circle_outline,
        title: 'Order Delivered',
        subtitle: 'Chicken Curry is delivered.',
        timeAgo: '20 min ago',
        isRead: true,
      ),
    ];

    return Scaffold(
      backgroundColor: kChefBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.chevron_left,
                              color: kChefAccent,
                              size: 20,
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Center(
                            child: Text(
                              'Notifications',
                              style: TextStyle(
                                fontSize: 22,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.bold,
                                color: kChefText,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 36),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // Notification list
                    ...notifications.map(
                      (n) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _NotificationCard(item: n),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const ChefBottomNav(currentIndex: 2),
          ],
        ),
      ),
    );
  }
}

class _NotificationItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String timeAgo;
  final bool isRead;

  const _NotificationItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.isRead,
  });
}

class _NotificationCard extends StatelessWidget {
  final _NotificationItem item;
  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: item.isRead ? kChefCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: item.isRead
              ? kChefGreen.withOpacity(0.2)
              : kChefGreen.withOpacity(0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: item.isRead
                  ? kChefGreen.withOpacity(0.15)
                  : kChefAccent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item.icon,
              color: item.isRead ? kChefGreen : kChefAccent,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        fontSize: 15,
                        color: kChefText,
                      ),
                    ),
                    Text(
                      item.timeAgo,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
