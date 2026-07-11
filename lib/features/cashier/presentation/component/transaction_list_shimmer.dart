import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/transaction_confirmation_pane.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class TransactionListShimmer extends StatelessWidget {
  final int numberOfItems;
  const TransactionListShimmer({super.key, required this.numberOfItems});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Shimmer.fromColors(
      baseColor: Colors.black12,
      highlightColor: Colors.black12.withOpacity(0.23),
      child: Column(
        children: List.generate(
          numberOfItems,
          (index) => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: TransactionConfirmationPane.productFlex,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 15,
                      decoration: BoxDecoration(
                        color: Theme.of(context).canvasColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    verticalMarginXS(),
                    Container(
                      height: 15,
                      constraints: BoxConstraints(maxWidth: screenWidth * 0.05),
                      decoration: BoxDecoration(
                        color: Theme.of(context).canvasColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
              horizontalMarginDefault(),
              Expanded(
                flex:
                    TransactionConfirmationPane.sizeFlex +
                    TransactionConfirmationPane.qtyFlex,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(flex: 1, child: SizedBox.shrink()),
                    SizedBox(
                      width: screenWidth * 0.03,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: Theme.of(context).canvasColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Expanded(flex: 4, child: SizedBox.shrink()),
                    SizedBox(
                      width: screenWidth * 0.03,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: Theme.of(context).canvasColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Expanded(flex: 3, child: SizedBox.shrink()),
                  ],
                ),
              ),
              horizontalMarginDefault(),
              Expanded(
                flex: TransactionConfirmationPane.priceFlex - 3,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: Theme.of(context).canvasColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              horizontalMarginDefault(),
              Expanded(
                flex: TransactionConfirmationPane.totalFlex - 3,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: Theme.of(context).canvasColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
