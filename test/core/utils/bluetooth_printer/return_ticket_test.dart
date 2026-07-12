import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/return_ticket.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Return buildReturn({
    Member? member,
    double underpaid = 0,
    double rounding = 0,
  }) {
    return Return(
      id: 'r-1',
      date: DateTime(2026, 7, 11),
      totalReturnedValue: 10000,
      totalExchangeValue: 10000,
      amountPaid: 0,
      returnLineItems: const [],
      exchangeItems: const [],
      shopDiscount: 0,
      invoiceNumber: 'INV-001',
      change: 0,
      deficit: 0,
      underpaid: underpaid,
      rounding: rounding,
      paymentMethod: PaymentMethod.Cash,
      transactionId: 't-1',
      member: member,
    );
  }

  test('prints the member name when a member is attached', () async {
    final returnObj = buildReturn(
      member: Member(
        id: 'm-1',
        name: 'Budi Santoso',
        address: '-',
        phone: '-',
        createdAt: '2026-01-01',
        birthDate: '1990-01-01',
      ),
    );

    final bytes = await returnTicket(returnObj);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Budi Santoso'), isTrue);
  });

  test('prints "Non Member" when no member is attached', () async {
    final returnObj = buildReturn(member: null);

    final bytes = await returnTicket(returnObj);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Non Member'), isTrue);
  });

  test('prints the pre-rounding amount and the rounding on top of the rounded underpaid', () async {
    final returnObj = buildReturn(underpaid: 4800, rounding: 50);

    final bytes = await returnTicket(returnObj);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Kekurangan Awal:'), isTrue);
    expect(text.contains('4.750'), isTrue);
    expect(text.contains('Pembulatan:'), isTrue);
    expect(text.contains('50'), isTrue);
    expect(text.contains('4.800'), isTrue);
  });
}
