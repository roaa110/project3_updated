import 'package:flutter/material.dart';
import 'CartScreen.dart';
import 'dart:convert';
import 'ReorderScreen.dart';
import 'orderscreen.dart';
import 'Cart.dart';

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
        home: const CartBadge());
  }
}
