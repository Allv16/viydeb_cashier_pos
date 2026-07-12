import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/reciept_ticket.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept_line_items.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/return/domain/payment_method.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Reciept buildReciept({
    Member? member,
    double totalAmount = 10000,
    double rounding = 0,
  }) {
    return Reciept(
      transactionId: 't-1',
      invoiceNumber: 'INV-001',
      totalAmount: totalAmount,
      amountPaid: totalAmount,
      change: 0,
      typedDiscount: 0,
      storeName: 'Toko Contoh',
      transactionDate: DateTime(2026, 7, 11),
      subTotal: 10000,
      lineItems: [
        RecieptLineItems(
          id: 'li-1',
          productSku: 'SKU-1',
          amount: 10000,
          quantity: 1,
          productName: 'Kategori|Produk Contoh',
          priceAtPurchase: 10000,
          size: 'M',
        ),
      ],
      paymentMethod: PaymentMethod.Cash,
      rounding: rounding,
      member: member,
    );
  }

  test('prints the member name when a member is attached', () async {
    final reciept = buildReciept(
      member: Member(
        id: 'm-1',
        name: 'Budi Santoso',
        address: '-',
        phone: '-',
        createdAt: '2026-01-01',
        birthDate: '1990-01-01',
      ),
    );

    final bytes = await recipetTicket(reciept);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Budi Santoso'), isTrue);
  });

  test('prints "Non Member" when no member is attached', () async {
    final reciept = buildReciept(member: null);

    final bytes = await recipetTicket(reciept);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Member: Non Member'), isTrue);
  });

  test('prints the pre-rounding amount and the rounding on top of the rounded total', () async {
    final reciept = buildReciept(totalAmount: 4800, rounding: 50);

    final bytes = await recipetTicket(reciept);
    final text = latin1.decode(bytes, allowInvalid: true);

    expect(text.contains('Total Awal:'), isTrue);
    expect(text.contains('4.750'), isTrue);
    expect(text.contains('Pembulatan:'), isTrue);
    expect(text.contains('50'), isTrue);
    expect(text.contains('4.800'), isTrue);
  });
}
