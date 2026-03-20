/*
import 'package:flutter/material.dart';
import '../shared/Shared.dart';

class ChefAddDishPage extends StatefulWidget {
  const ChefAddDishPage({super.key});
  @override
  State<ChefAddDishPage> createState() => _ChefAddDishPageState();
}

class _ChefAddDishPageState extends State<ChefAddDishPage> {
  final _dishNameCtrl = TextEditingController();
  final _ingredientsCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  String _selectedCuisine = 'Cuisine';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kChefBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    blurRadius: 6)
                              ],
                            ),
                            child: const Icon(Icons.chevron_left,
                                color: kChefAccent, size: 20),
                          ),
                        ),
                        const Text(
                          'Add New Dish',
                          style: TextStyle(
                            fontSize: 20,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.bold,
                            color: kChefText,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.close, color: kChefAccent),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Image picker + label in row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Image box
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: kChefCard,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: kChefGreen.withOpacity(0.4), width: 1.5),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt_outlined,
                                      color: kChefAccent.withOpacity(0.6),
                                      size: 28),
                                  const SizedBox(height: 4),
                                  Container(
                                    width: 22,
                                    height: 22,
                                    decoration: BoxDecoration(
                                      color: kChefAccent,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Icon(Icons.add,
                                        color: Colors.white, size: 16),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Dish Image',
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.grey.shade500,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Dish Name
                    _AddFormField(
                      controller: _dishNameCtrl,
                      leadingIcon: Icons.restaurant_menu,
                      hint: 'Dish Name',
                    ),
                    const SizedBox(height: 14),

                    // Ingredients label
                    const Text(
                      'Ingredients',
                      style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: kChefText),
                    ),
                    const SizedBox(height: 8),

                    // Ingredients box
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: kChefGreen.withOpacity(0.3)),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 4),
                      child: TextField(
                        controller: _ingredientsCtrl,
                        maxLines: 3,
                        style: const TextStyle(fontSize: 13, color: kChefText),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: '...',
                          isDense: true,
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Cuisine dropdown
                    _AddDropdownField(
                      value: _selectedCuisine,
                      leadingIcon: Icons.soup_kitchen_outlined,
                      items: [
                        'Cuisine',
                        'The Arabian Gulf',
                        'Mediterranean',
                        'Oriental',
                        'International'
                      ],
                      onChanged: (v) => setState(() => _selectedCuisine = v!),
                    ),
                    const SizedBox(height: 14),

                    // Price row
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: kChefGreen.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          const Text('JOD',
                              style: TextStyle(
                                  color: kChefAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _priceCtrl,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(
                                  fontSize: 13.5, color: kChefText),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Price',
                                hintStyle: TextStyle(
                                    color: Colors.grey,
                                    fontStyle: FontStyle.italic),
                                isDense: true,
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down,
                              color: kChefAccent, size: 20),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Estimated Time
                    _AddFormField(
                      controller: _timeCtrl,
                      leadingIcon: Icons.access_time,
                      hint: 'Estimated Time',
                      hintSuffix: 'e.g 20 min',
                    ),
                    const SizedBox(height: 24),

                    // + Add Item button
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text(
                          'Add Item',
                          style: TextStyle(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w600,
                              fontSize: 15),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kChefGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 48, vertical: 13),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Cancel + Save Dish
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: kChefAccent),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                  color: kChefAccent,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kChefGreen,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            child: const Text(
                              'Save Dish',
                              style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            const ChefBottomNav(currentIndex: 3),
          ],
        ),
      ),
    );
  }
}

class _AddFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? leadingIcon;
  final String? hintSuffix;

  const _AddFormField({
    required this.controller,
    required this.hint,
    this.leadingIcon,
    this.hintSuffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kChefGreen.withOpacity(0.3)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: TextField(
        controller: controller,
        style: const TextStyle(fontSize: 13.5, color: kChefText),
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: leadingIcon != null
              ? Icon(leadingIcon, color: kChefAccent, size: 18)
              : null,
          prefixIconConstraints: const BoxConstraints(minWidth: 36),
          hintText: hintSuffix != null ? '$hint    $hintSuffix' : hint,
          hintStyle: const TextStyle(
              color: Colors.grey, fontStyle: FontStyle.italic, fontSize: 13.5),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

class _AddDropdownField extends StatelessWidget {
  final String value;
  final IconData leadingIcon;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _AddDropdownField({
    required this.value,
    required this.leadingIcon,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kChefGreen.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(leadingIcon, color: kChefAccent, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              underline: const SizedBox(),
              icon: const Icon(Icons.keyboard_arrow_down, color: kChefAccent),
              items: items
                  .map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(e,
                          style: const TextStyle(
                              fontSize: 13.5,
                              color: kChefText,
                              fontStyle: FontStyle.italic))))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
*/
