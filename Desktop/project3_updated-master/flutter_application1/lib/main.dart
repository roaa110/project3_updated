import 'package:flutter/material.dart';
import 'Widget/BottomNavBar.dart';
import 'screen/CheckoutScreen.dart';
import 'screen/ReorderScreen.dart';
import 'screen/orderscreen.dart';
import 'screen/CartScreen.dart';

void main() => runApp(const MatbakhiApp());

class MatbakhiApp extends StatelessWidget {
  const MatbakhiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MatbakhiApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'serif',
        useMaterial3: true,
      ),
      home: const MainWrapper(),
    );
  }
}

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 2;

  late final List<Widget> _pages = [
    const Center(child: Text('Home Screen - قريباً')),
    const CheckoutScreen(),
    const CartScreen(),
    const ReorderScreen(),
    const TrackOrderScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavBar(
        activeIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
