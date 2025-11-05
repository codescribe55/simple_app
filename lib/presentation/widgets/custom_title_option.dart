import 'package:flutter/material.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';

class CustomTitleOption extends StatelessWidget {
  final List<String> options;
  final String? selectedOption;
  final Function(String) onSelected;
  final double width;
  final double spacing;

  const CustomTitleOption({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.onSelected,
    this.width = 120,
    this.spacing = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: options
          .map(
            (option) => Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing / 2),
              child: _buildTitleOption(option),
            ),
          )
          .toList(),
    );
  }

  Widget _buildTitleOption(String title) {
    final bool isSelected = selectedOption == title;
    return GestureDetector(
      onTap: () => onSelected(title),
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColour.hkmUdaipur : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColour.hkmUdaipur,
            width: 1.5,
          ),
        ),
        child: Center(
          child: CustomTextWidget(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColour.hkmUdaipur,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
