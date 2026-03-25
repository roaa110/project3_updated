/*
import 'package:flutter/material.dart';
import '../shared/Shared.dart';

class ChefOrdersPage extends StatefulWidget {
  const ChefOrdersPage({super.key});
  @override
  State<ChefOrdersPage> createState() => _ChefOrdersPageState();
}

class _ChefOrdersPageState extends State<ChefOrdersPage> {
  // 0 = قائمة الطلبات، 1 = عرض تفاصيل الطلب
  int _view = 0;
  _Order? _selectedOrder;

  // --- قائمة الطلبات النشطة (تم إصلاح الأقواس وإضافة الصور) ---
  final List<_Order> _activeOrders = [
    _Order(
      dishName: 'Kibbeh',
      price: '1.50 JOD',
      time: '20 minutes',
      status: 'Pending',
      statusColor: const Color(0xFFE8A838),
      customer: 'Heba Emad',
      orderId: '2003',
      quantity: 2,
      payment: 'Cash',
      total: '3.00 JOD',
      color: const Color(0xFFD4A860),
      imagepath: 'assets/images/A2.jpg',
    ),
    _Order(
      dishName: 'Pasta',
      price: '3 JOD',
      time: '20 minutes',
      status: 'Pending',
      statusColor: const Color(0xFFE8A838),
      customer: 'Amal Raed',
      orderId: '2004',
      quantity: 1,
      payment: 'Online',
      total: '3.00 JOD',
      color: const Color(0xFFB8C880),
      imagepath: 'assets/images/A1.jpg',
    ),
    _Order(
      dishName: 'Lemon Cake',
      price: '5 JOD',
      time: '20 minutes',
      status: 'Pending',
      statusColor: const Color(0xFFE8A838),
      customer: 'Zaina Ababneh',
      orderId: '2005',
      quantity: 1,
      payment: 'Cash',
      total: '5.00 JOD',
      color: const Color(0xFFE8D090),
      imagepath: 'assets/images/A2.jpg',
    ),
  ];

  // --- قائمة الطلبات المكتملة ---
  final List<_Order> _completedOrders = [
    _Order(
      dishName: 'Tabbouleh',
      price: '5 JOD',
      time: '20 minutes',
      status: 'Delivered',
      statusColor: const Color(0xFF6BAF6B),
      customer: 'Sara Ali',
      orderId: '1998',
      quantity: 1,
      payment: 'Cash',
      total: '5.00 JOD',
      color: const Color(0xFF9DC87A),
      discountedPrice: '3.50 JOD',
      imagepath: 'assets/images/A4.jpg',
    ),
    _Order(
      dishName: 'Arugula Salad',
      price: '2 JOD',
      time: '20 minutes',
      status: 'Cancelled',
      statusColor: const Color(0xFFE05252),
      customer: 'Omar Khalid',
      orderId: '1996',
      quantity: 1,
      payment: 'Cash',
      total: '2.00 JOD',
      color: const Color(0xFF90A860),
      cancelReason: 'Cancelled by Chef: Kitchen closing soon',
      imagepath: 'assets/images/A4.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kChefBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _view == 0 ? _buildList() : _buildDetail()),
            const ChefBottomNav(currentIndex: 2),
          ],
        ),
      ),
    );
  }

  // ── بناء قائمة الطلبات ──────────────────────────
  Widget _buildList() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader('Orders', isBackable: false),
          const SizedBox(height: 20),

          // الطلبات النشطة
          ..._activeOrders.map((order) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ActiveOrderCard(
                  order: order,
                  onViewDetail: () => setState(() {
                    _selectedOrder = order;
                    _view = 1;
                  }),
                ),
              )),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Completed',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: kChefText,
              ),
            ),
          ),

          // الطلبات المكتملة
          ..._completedOrders.map((order) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _CompletedOrderCard(order: order),
              )),
        ],
      ),
    );
  }

  // ── بناء تفاصيل الطلب ──────────────────────────
  Widget _buildDetail() {
    final o = _selectedOrder!;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader('Order Details', isBackable: true),
          const SizedBox(height: 20),

          // صورة الطبق الحقيقية
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              o.imagepath ?? '',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 180,
                width: double.infinity,
                color: o.color,
                child: const Icon(Icons.restaurant,
                    size: 60, color: Colors.white60),
              ),
            ),
          ),
          const SizedBox(height: 18),

          Text(
            o.dishName,
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: kChefText),
          ),
          const SizedBox(height: 8),
          _DetailRow(label: 'Customer:', value: o.customer),
          _DetailRow(label: 'Order ID:', value: '#${o.orderId}'),
          _DetailRow(label: 'Quantity:', value: '${o.quantity} Pieces'),
          const SizedBox(height: 16),

          // حالة التحضير
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: kChefGreen.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.soup_kitchen_outlined, color: kChefGreen, size: 16),
                SizedBox(width: 5),
                Text('Preparing',
                    style: TextStyle(
                        color: kChefGreen,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 18),

          const Text('Payment Info',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                  color: kChefText)),
          const SizedBox(height: 8),
          _DetailRow(label: 'Method:', value: o.payment),
          _DetailRow(label: 'Status:', value: 'Pending'),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Price',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      fontSize: 15,
                      color: kChefText)),
              Text(o.total,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: kChefAccent)),
            ],
          ),
          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => _view = 0),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: kChefAccent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(color: kChefAccent)),
              ),
              child: const Text('Mark as Ready',
                  style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600,
                      fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت الهيدر المشترك
  Widget _buildHeader(String title, {required bool isBackable}) {
    return Row(
      children: [
        GestureDetector(
          onTap: () =>
              isBackable ? setState(() => _view = 0) : Navigator.pop(context),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.08), blurRadius: 6)
                ]),
            child: const Icon(Icons.chevron_left, color: kChefAccent, size: 20),
          ),
        ),
        Expanded(
            child: Center(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                        color: kChefText)))),
        const SizedBox(width: 36),
      ],
    );
  }
}

// ── موديل الطلب ──────────────────────────
class _Order {
  final String dishName, price, time, status, customer, orderId, payment, total;
  final Color statusColor, color;
  final int quantity;
  final String? discountedPrice, cancelReason, imagepath;

  const _Order({
    required this.dishName,
    required this.price,
    required this.time,
    required this.status,
    required this.statusColor,
    required this.customer,
    required this.orderId,
    required this.quantity,
    required this.payment,
    required this.total,
    required this.color,
    required this.imagepath,
    this.discountedPrice,
    this.cancelReason,
  });
}

// ── كارت الطلب النشط ──────────────────────────
class _ActiveOrderCard extends StatelessWidget {
  final _Order order;
  final VoidCallback onViewDetail;
  const _ActiveOrderCard({required this.order, required this.onViewDetail});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onViewDetail,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)
            ]),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    order.imagepath ?? '',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) =>
                        Container(width: 56, height: 56, color: order.color),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(order.dishName,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: kChefText)),
                          Text(order.price,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: kChefText)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.access_time,
                              size: 12, color: Colors.grey),
                          const SizedBox(width: 3),
                          Text(order.time,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey)),
                          const Spacer(),
                          _buildStatusBadge(order.status, order.statusColor),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildActionBtn(
                    'Accept', kChefGreen.withOpacity(0.15), kChefGreen),
                const SizedBox(width: 10),
                _buildActionBtn(
                    'Decline', const Color(0xFFE8C8A0), kChefAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionBtn(String label, Color bg, Color text) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
            backgroundColor: bg,
            foregroundColor: text,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20))),
        child: Text(label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
      ),
    );
  }
}

// ── كارت الطلب المكتمل ──────────────────────────
class _CompletedOrderCard extends StatelessWidget {
  final _Order order;
  const _CompletedOrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  order.imagepath ?? '',
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) =>
                      Container(width: 56, height: 56, color: order.color),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(order.dishName,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: kChefText)),
                        Text(order.discountedPrice ?? order.price,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                color: kChefAccent)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 12, color: Colors.grey),
                        const SizedBox(width: 3),
                        Text(order.time,
                            style: const TextStyle(
                                fontSize: 11, color: Colors.grey)),
                        const Spacer(),
                        _buildStatusBadge(order.status, order.statusColor),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (order.cancelReason != null)
            Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(order.cancelReason!,
                    style: const TextStyle(fontSize: 11, color: Colors.grey))),
        ],
      ),
    );
  }
}

// ── ويدجت مساعدة ──────────────────────────
Widget _buildStatusBadge(String text, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
        color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
    child: Text(text,
        style:
            TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
  );
}

class _DetailRow extends StatelessWidget {
  final String label, value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Text('$label ',
              style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13.5,
                  color: kChefText)),
          Text(value,
              style: const TextStyle(fontSize: 13.5, color: Color(0xFF7A6050))),
        ],
      ),
    );
  }
}
*/
