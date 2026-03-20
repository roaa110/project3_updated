import 'package:flutter/material.dart';
import '../Widget/bottomPill.dart';
import '../Widget/header.dart';
import '../classes/colors.dart';
import 'package:mymatbake/Widget/BottomNavBar.dart';
import '../Widget/backButton.dart';
import '../Widget/dishCard.dart';

class ReorderScreen extends StatefulWidget {
  const ReorderScreen({super.key});
  @override
  State<ReorderScreen> createState() => _ReorderScreenState();
}

class _ReorderScreenState extends State<ReorderScreen> {
  int _activeNav = 3;
  bool _reordering = false;

  void _handleReorder() {
    setState(() => _reordering = true);
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _reordering = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              backButton(context),
              header(),
              const SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: dishCard(
                  reordering: _reordering,
                  onReorder: _handleReorder,
                ),
              ),
              const SizedBox(height: 50),
              bottomPill(),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
