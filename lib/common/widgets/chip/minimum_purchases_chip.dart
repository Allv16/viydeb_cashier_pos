import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:flutter/material.dart';

Widget minimumPurchasesChip(int minimumPurchases) =>
    titleSmallText("M$minimumPurchases", color: AppColors.warning);
