/*

import 'package:flutter/material.dart';
import '../shared/Shared.dart';

class UserPaymentPage extends StatefulWidget {
  const UserPaymentPage({super.key});
  @override
  State<UserPaymentPage> createState() => _UserPaymentPageState();
}

class _UserPaymentPageState extends State<UserPaymentPage> {
  // 0 = order summary, 1 = track order
  int _view = 0;

  final _orderItems = [
    _CartItem(name: 'Pasta', qty: 1, price: 3.00),
    _CartItem(name: 'Season Salad', qty: 2, price: 6.00),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kUserBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _view == 0 ? _buildOrderSummary() : _buildTrackOrder(),
            ),
            const UserBottomNav(currentIndex: 2),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary() {
    final basketTotal = _orderItems.fold(0.0, (s, e) => s + e.price);
    const deliveryFee = 1.00;
    final orderTotal = basketTotal + deliveryFee;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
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
                color: kUserAccent,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 22),

          // Your Order section
          const Text(
            'Your Order',
            style: TextStyle(
              fontSize: 20,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              color: kUserText,
            ),
          ),
          const SizedBox(height: 14),

          // Order items
          ..._orderItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _OrderItemRow(item: item),
            ),
          ),

          const SizedBox(height: 6),
          const Divider(color: Color(0xFFD4C090), thickness: 1),
          const SizedBox(height: 14),

          // Payment Summary section
          const Text(
            'Payment Summary',
            style: TextStyle(
              fontSize: 18,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              color: kUserText,
            ),
          ),
          const SizedBox(height: 12),

          _SummaryRow(
            label: 'Basket Total',
            value: '${basketTotal.toStringAsFixed(2)} JOD',
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Delivery Fee',
            value: '${deliveryFee.toStringAsFixed(2)} JOD',
          ),
          const SizedBox(height: 12),
          _SummaryRow(
            label: 'Order Total',
            value: '${orderTotal.toStringAsFixed(2)} JOD',
            isBold: true,
          ),

          const SizedBox(height: 18),
          const Divider(color: Color(0xFFD4C090), thickness: 1),
          const SizedBox(height: 14),

          // Delivery To
          const Text(
            'Delivery To',
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              color: kUserText,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFE0C880).withOpacity(0.6),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: kUserAccent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: kUserAccent,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Tabarbour',
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: kUserText,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Note
          const Text(
            'Note',
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              color: kUserText,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFE0C880).withOpacity(0.6),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Pay With
          const Text(
            'Pay With',
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              color: kUserText,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFE0C880).withOpacity(0.6),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.attach_money, color: kUserAccent, size: 22),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Cash',
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: kUserText,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Place Order button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => _view = 1),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8C878),
                foregroundColor: kUserText,
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Place Order ${orderTotal.toStringAsFixed(2)} JOD',
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildTrackOrder() {
    final steps = [
      _TrackStep(
        label: 'Placed',
        isDone: true,
        isActive: false,
        icon: Icons.check_circle,
      ),
      _TrackStep(
        label: 'Confirmed',
        isDone: true,
        isActive: false,
        icon: Icons.check_circle,
      ),
      _TrackStep(
        label: 'Being Prepared',
        isDone: false,
        isActive: true,
        icon: Icons.soup_kitchen_outlined,
      ),
      _TrackStep(
        label: 'Out for Delivery',
        isDone: false,
        isActive: false,
        icon: Icons.delivery_dining_outlined,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          GestureDetector(
            onTap: () => setState(() => _view = 0),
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
                color: kUserAccent,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 24),

          const Center(
            child: Text(
              'Track Order',
              style: TextStyle(
                fontSize: 22,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: kUserText,
              ),
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              'Order ID :3756',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 32),

          // Tracking steps
          ...List.generate(steps.length, (i) {
            final step = steps[i];
            final isLast = i == steps.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: step.isDone
                            ? kUserAccent.withOpacity(0.15)
                            : step.isActive
                            ? const Color(0xFFE8C878).withOpacity(0.3)
                            : Colors.grey.shade100,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: step.isDone
                              ? kUserAccent
                              : step.isActive
                              ? kUserAccent.withOpacity(0.6)
                              : Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        step.icon,
                        color: step.isDone
                            ? kUserAccent
                            : step.isActive
                            ? kUserAccent.withOpacity(0.7)
                            : Colors.grey.shade400,
                        size: 22,
                      ),
                    ),
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 36,
                        color: step.isDone
                            ? kUserAccent.withOpacity(0.4)
                            : Colors.grey.shade200,
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    step.label,
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      fontWeight: step.isActive
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: step.isDone || step.isActive
                          ? kUserText
                          : Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 32),

          // Order summary card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0C8),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE8C878)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '1x Tabbouleh',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: kUserText,
                      ),
                    ),
                    Text(
                      '1x Kibbeh',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: kUserText,
                      ),
                    ),
                  ],
                ),
                const Text(
                  '6.50 JOR',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: kUserAccent,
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

// ── Data classes ─────────────────────────────────────────────────────────────

class _CartItem {
  final String name;
  final int qty;
  final double price;
  const _CartItem({required this.name, required this.qty, required this.price});
}

class _TrackStep {
  final String label;
  final bool isDone, isActive;
  final IconData icon;
  const _TrackStep({
    required this.label,
    required this.isDone,
    required this.isActive,
    required this.icon,
  });
}

// ── Row widgets ───────────────────────────────────────────────────────────────

class _OrderItemRow extends StatefulWidget {
  final _CartItem item;
  const _OrderItemRow({required this.item});
  @override
  State<_OrderItemRow> createState() => _OrderItemRowState();
}

class _OrderItemRowState extends State<_OrderItemRow> {
  late int _qty;
  @override
  void initState() {
    super.initState();
    _qty = widget.item.qty;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dish info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.item.name,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 15,
                  color: kUserText,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  // Delete icon
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFD4B880)),
                      ),
                      child: const Icon(
                        Icons.delete_outline,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Qty controls
                  Container(
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFD4B880)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () =>
                              setState(() => _qty = (_qty - 1).clamp(1, 99)),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(
                              Icons.remove_circle_outline,
                              size: 16,
                              color: kUserAccent,
                            ),
                          ),
                        ),
                        Text(
                          '$_qty',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: kUserText,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _qty++),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(
                              Icons.add_circle_outline,
                              size: 16,
                              color: kUserAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Text(
          '${(widget.item.price * _qty).toStringAsFixed(2)} JOD',
          style: const TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: kUserText,
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label, value;
  final bool isBold;
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: kUserText,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: kUserText,
          ),
        ),
      ],
    );
  }
}
*/
