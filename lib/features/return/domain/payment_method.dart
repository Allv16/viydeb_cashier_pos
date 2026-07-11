// ignore_for_file: constant_identifier_names

enum PaymentMethod { Cash, BankTransfer, Qris }

String paymentMethodToString(PaymentMethod paymentMethod) {
  switch (paymentMethod) {
    case PaymentMethod.Cash:
      return 'Tunai';
    case PaymentMethod.BankTransfer:
      return 'Transfer';
    case PaymentMethod.Qris:
      return 'QRIS';
  }
}
