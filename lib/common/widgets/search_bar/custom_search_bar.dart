import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  final Function(String) onChanged;
  final VoidCallback onClear;
  final String placeholder;
  const CustomSearchBar({
    required this.onChanged,
    required this.onClear,
    super.key,
    required this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    var fieldText = TextEditingController();
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).canvasColor,
        borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 0,
            offset: const Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: TextField(
        controller: fieldText,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
            borderSide: BorderSide.none,
          ),
          prefixIcon: const Icon(Icons.search, size: 24),
          filled: true,
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear_rounded),
            iconSize: 16,
            onPressed: () {
              fieldText.clear();
              onClear();
            },
          ),
          label: bodyMediumText(placeholder, color: Colors.grey.shade600),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          fillColor: Theme.of(context).primaryColorLight.withOpacity(.1),
        ),
        onChanged: onChanged,
      ),
    );
  }
}
