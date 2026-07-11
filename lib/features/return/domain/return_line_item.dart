import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_line_item.freezed.dart';
part 'return_line_item.g.dart';

@freezed
abstract class ReturnLineItem with _$ReturnLineItem {
  @JsonSerializable(explicitToJson: true)
  factory ReturnLineItem({
    @JsonKey(name: "line_item_id") required String lineItemId,
    @JsonKey(name: "returned_quantity") required int quantity,
  }) = _ReturnLineItem;

  factory ReturnLineItem.fromJson(Map<String, dynamic> json) =>
      _$ReturnLineItemFromJson(json);

  factory ReturnLineItem.fromRecieptLineItem(
    RecieptLineItems recieptLineItems,
  ) {
    return ReturnLineItem(
      lineItemId: recieptLineItems.id,
      quantity: recieptLineItems.quantity,
    );
  }
}
