/*
import 'package:flutter/material.dart';
import '../shared/Shared.dart';
import '../foodimage/foodImage.dart';

class ChefEditDishPage extends StatefulWidget {
  const ChefEditDishPage({super.key});
  @override
  State<ChefEditDishPage> createState() => _ChefEditDishPageState();
}

class _ChefEditDishPageState extends State<ChefEditDishPage> {
  final _dishNameCtrl = TextEditingController(text: 'Madfoon Chicken');
  final _ingredientsCtrl = TextEditingController(
    text: 'Rice, Chicken, Potatos, Saffron & Turmeic',
  );
  final _priceCtrl = TextEditingController(text: '5.00');
  final _timeCtrl = TextEditingController(text: '20 min');
  String _selectedCuisine = 'The Arabian Gulf';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kChefBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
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
                        const Text(
                          'Edit Dish',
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

                    // Dish Image picker
                    Container(
                      height: 110,
                      width: 110,
                      decoration: BoxDecoration(
                        color: kChefCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: kChefGreen.withOpacity(0.4),
                          width: 1.5,
                        ),
                      ),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              color: const Color(0xFFD4C080),
                              child: Center(
                                child: foodImage('assets/images/A3.jpg'),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: kChefAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 120),
                              child: Text(
                                'Dish Image',
                                style: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  color: Colors.grey.shade500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Dish Name
                    _FormField(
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
                        color: kChefText,
                      ),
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
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: TextField(
                        controller: _ingredientsCtrl,
                        maxLines: 3,
                        style: const TextStyle(fontSize: 13, color: kChefText),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Cuisine dropdown
                    _DropdownField(
                      value: _selectedCuisine,
                      leadingIcon: Icons.soup_kitchen_outlined,
                      items: [
                        'The Arabian Gulf',
                        'Mediterranean',
                        'Oriental',
                        'International',
                      ],
                      onChanged: (v) => setState(() => _selectedCuisine = v!),
                    ),
                    const SizedBox(height: 14),

                    // Price
                    _FormField(
                      controller: _priceCtrl,
                      hint: 'Price',
                      prefixText: 'JOD',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 14),

                    // Estimated Time
                    _FormField(
                      controller: _timeCtrl,
                      leadingIcon: Icons.access_time,
                      hint: 'Estimated Time',
                    ),
                    const SizedBox(height: 20),

                    // Edit Ingredient button
                    Center(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.edit,
                          size: 16,
                          color: kChefGreen,
                        ),
                        label: const Text(
                          '+ Edit Ingredient',
                          style: TextStyle(
                            color: kChefGreen,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: kChefGreen),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Cancel + Save
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: kChefAccent),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                color: kChefAccent,
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w600,
                              ),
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
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Save Dish',
                              style: TextStyle(
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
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

// ── Shared form widgets ─────────────────────────────────────────────────────

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? leadingIcon;
  final String? prefixText;
  final TextInputType? keyboardType;

  const _FormField({
    required this.controller,
    required this.hint,
    this.leadingIcon,
    this.prefixText,
    this.keyboardType,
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
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 13.5, color: kChefText),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontStyle: FontStyle.italic,
          ),
          prefixIcon: leadingIcon != null
              ? Icon(leadingIcon, color: kChefAccent, size: 18)
              : prefixText != null
                  ? Padding(
                      padding: const EdgeInsets.only(right: 6, top: 14),
                      child: Text(
                        prefixText!,
                        style: const TextStyle(
                          color: kChefAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    )
                  : null,
          prefixIconConstraints: const BoxConstraints(minWidth: 36),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String value;
  final IconData leadingIcon;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownField({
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
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        e,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: kChefText,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  )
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
