import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

String formatDoubleToCurrency(double number) {
  return number.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
        (Match match) => '${match[1]}.',
      );
}

String formartToRupiah(double value) {
  final formarter =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
  return formarter.format(value);
}

String formartToRupiahWithSpaces(double value) {
  final formarter =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  return formarter.format(value);
}

CurrencyTextInputFormatter currencyFormatter =
    CurrencyTextInputFormatter.simpleCurrency(
  decimalDigits: 0,
  locale: 'id_ID',
);

List<double> generateCashSuggestions(double totalAmount) {
  // total amount 161.000
  // List of common cash denominations
  List<double> denominations = [1000, 2000, 5000, 10000, 20000, 50000, 100000];
  List<double> cashSuggestions = [];

  for (int i = denominations.length - 1; i >= 0; i--) {
    double denomination = denominations[i]; // 100.000
    int times = totalAmount ~/ denomination; // times: 1
    if (times == 0) continue;
    double remainder = totalAmount % denomination;
    double total = denomination * times; // total from first denomination
    for (int j = i - 1; j >= 0; j--) {
      denomination = denominations[j]; // 50.000
      total += denomination;
      while (total < totalAmount) {
        int k = j - 1;
        remainder = totalAmount % total;
      }
      remainder = remainder % denomination;
      times = remainder ~/ denomination; // times: 1
      total += denomination * times;
    }
    cashSuggestions.add(total);
  }
  return cashSuggestions;
}

List<int> rekomendasiPembayaran(int totalBelanja) {
  // Daftar nominal uang kertas di Indonesia
  List<int> nominal = [100000, 50000, 20000, 10000, 5000, 2000, 1000];
  Set<int> kemungkinan = {totalBelanja}; // Menyimpan hasil unik

  // Tambahkan nominal yang lebih besar dari total belanja
  for (int uang in nominal) {
    if (uang > totalBelanja) {
      kemungkinan.add(uang);
    }
  }

  // Hapus duplikasi, urutkan hasil, dan ambil maksimal 6 nilai
  List<int> hasil = kemungkinan.toList()..sort();
  return hasil.take(6).toList();
}

List<List<int>> getDenominationCombinations(int totalAmount) {
  // Available denominations in Rp.
  List<int> denominations = [100000, 50000, 20000, 10000, 5000, 2000, 1000];

  // List to store valid combinations.
  List<List<int>> validCombinations = [];

  // Function to find all combinations of denominations that sum to at least the total amount.
  void findCombinations(List<int> combination, int currentSum, int start) {
    if (currentSum >= totalAmount) {
      validCombinations
          .add(List.from(combination)); // Add the combination if sum is valid
      return;
    }

    for (int i = start; i < denominations.length; i++) {
      combination.add(denominations[i]); // Add the current denomination
      findCombinations(combination, currentSum + denominations[i],
          i); // Recursively add more denominations
      combination.removeLast(); // Backtrack
    }
  }

  // Start the recursive function
  findCombinations([], 0, 0);

  return validCombinations;
}

List<int> getTotalPaidSuggestion(int totalAmount) {
  List<int> suggestions = [];
  //sum all denominationComination
  var denominationCombinations = getDenominationCombinations(totalAmount);
  for (var denominationCombination in denominationCombinations) {
    suggestions.add(denominationCombination.reduce((a, b) => a + b));
  }

  //sort and remove duplicates
  suggestions = suggestions.toSet().toList();

  return suggestions;
}

class InvoiceNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Ensure the input starts with "GMB-"
    if (!newValue.text.startsWith('GMB-')) {
      return TextEditingValue(
        text: 'GMB-',
        selection: TextSelection.collapsed(offset: 4),
      );
    }

    // Remove any non-digit characters
    String cleanedText = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

// Limit the cleaned text to 9 digits
    if (cleanedText.length > 9) {
      cleanedText = cleanedText.substring(0, 9);
    }

    // Format the text as "GMB-XXXXXX-XXX"
    String formattedText = 'GMB-';
    if (cleanedText.length > 6) {
      formattedText +=
          '${cleanedText.substring(0, 6)}-${cleanedText.substring(6)}';
    } else if (cleanedText.isNotEmpty) {
      formattedText += cleanedText;
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
