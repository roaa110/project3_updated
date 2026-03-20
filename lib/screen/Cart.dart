import 'package:flutter/material.dart';
import 'package:mymatbake/screen/CartScreen.dart';
import 'dart:convert';
import 'package:mymatbake/screen/ReorderScreen.dart';
import 'package:mymatbake/screen/orderscreen.dart';
import 'package:mymatbake/screen/Cart.dart';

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
