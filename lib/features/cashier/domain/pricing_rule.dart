import 'package:freezed_annotation/freezed_annotation.dart';

part 'pricing_rule.freezed.dart';
part 'pricing_rule.g.dart';

@freezed
abstract class PricingRule with _$PricingRule {
  factory PricingRule({
    @JsonKey(name: 'current_price') required double currentPrice,
    @JsonKey(name: 'minimum_quantity') required int minimumQuantity,
  }) = _PricingRule;

  factory PricingRule.fromJson(Map<String, dynamic> json) =>
      _$PricingRuleFromJson(json);
}
