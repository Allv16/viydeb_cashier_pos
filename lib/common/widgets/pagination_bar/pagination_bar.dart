import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/filled_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/chip/chip.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:flutter/material.dart';

class PaginationBar extends StatelessWidget {
  const PaginationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        titleSmallText("1-10 dari 1000"),
        Row(
          children: [
            iconButtonDefault(Icons.arrow_left_outlined, () {}),
            horizontalMarginSmall(),
            _pageButton(context, "1", isSelected: true, onPressed: () {}),
            horizontalMarginSmall(),
            _pageButton(context, "2", isSelected: false, onPressed: () {}),
            horizontalMarginSmall(),
            _pageButton(context, "3", isSelected: false, onPressed: () {}),
            horizontalMarginSmall(),
            chipFilled(labelLargeText("...")),
            _pageButton(context, "100", isSelected: false, onPressed: () {}),
            horizontalMarginSmall(),
            iconButtonDefault(Icons.arrow_right_outlined, () {}),
          ],
        ),
      ],
    );
  }

  Widget _pageButton(
    BuildContext context,
    String text, {
    bool isSelected = false,
    required VoidCallback onPressed,
  }) {
    return isSelected
        ? chipFilled(
            labelLargeText(text, color: Theme.of(context).canvasColor),
            color: Theme.of(context).primaryColor,
          )
        : filledButtonRoundedSM(labelLargeText(text), onPressed: () {});
  }
}
