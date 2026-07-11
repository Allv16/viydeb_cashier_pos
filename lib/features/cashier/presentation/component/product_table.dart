import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/component/product_list.dart';
import 'package:flutter/material.dart';

class ProductTable extends StatelessWidget {
  const ProductTable({super.key});
  static const _idFlex = 14;
  static const _unitFlex = 9;
  static const _ukuranFlex = 7;
  static const _kategoriFlex = 20;
  static const _namaFlex = 27;
  static const _hargaFlex = 12;
  static const _infoFlex = 5;
  static const _actionButtonFlex = 5;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.80,
      padding: const EdgeInsets.symmetric(
        vertical: PaddingConstants.PADDING_XS,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
        color: Theme.of(context).canvasColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 0,
            offset: const Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        children: [_header(context), verticalMarginXS(), ProductsList()],
      ),
    );
  }

  Widget _header(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: PaddingConstants.PADDING_DEFAULT,
    ),
    child: Row(
      children: [
        Expanded(flex: _idFlex, child: titleMediumText("#")),
        Expanded(flex: _unitFlex, child: titleMediumText("UNIT")),
        Expanded(flex: _ukuranFlex, child: titleMediumText("UK")),
        Expanded(flex: _kategoriFlex, child: titleMediumText("KATEGORI")),
        Expanded(flex: _namaFlex, child: titleMediumText("NAMA")),
        Expanded(flex: _hargaFlex, child: titleMediumText("HARGA")),
        Expanded(flex: _infoFlex, child: SizedBox.shrink()),
        Expanded(flex: _actionButtonFlex, child: SizedBox.shrink()),
      ],
    ),
  );
}
