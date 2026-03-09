import 'package:flutter/material.dart';

class HomeCategoryFilters extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final bool isLoading;
  final Function(String) onCategorySelected;

  const HomeCategoryFilters({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.isLoading,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const SizedBox.shrink();

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;
          final displayTitle = category.replaceAll('-', ' ').toUpperCase();

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(
                displayTitle,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              selected: isSelected,
              selectedColor: Colors.blueAccent,
              backgroundColor: Colors.grey.shade200,
              showCheckmark: false,
              onSelected: (_) => onCategorySelected(category),
            ),
          );
        },
      ),
    );
  }
}
