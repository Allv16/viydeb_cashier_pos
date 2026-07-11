import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final double scaleToScreen;
  final String title;
  final String subtitle;
  const EmptyState({
    super.key,
    this.scaleToScreen = .2,
    this.title = 'Tidak ada Data',
    this.subtitle = 'Tambahkan Data Terlebih Dahulu',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'lib/core/assets/images/empty_state.png',
            width: MediaQuery.of(context).size.width * scaleToScreen,
          ),
          verticalMarginDefault(),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.secondary.withOpacity(.5),
            ),
          ),
        ],
      ),
    );
  }
}
