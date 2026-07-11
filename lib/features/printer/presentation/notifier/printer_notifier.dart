import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/daily_report_ticket.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/reciept_ticket.dart';
import 'package:viydeb_cashier_pos/core/utils/bluetooth_printer/return_ticket.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/dashboard/domain/dashboard_summary.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/domain/printer.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/repository/saved_device_repository.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'printer_notifier.g.dart';

@Riverpod(keepAlive: true)
class SavedDeviceNotifier extends _$SavedDeviceNotifier {
  @override
  Future<BluetoothDevice?> build() async {
    return await fetchSavedDevice();
  }

  Future<BluetoothDevice?> fetchSavedDevice() {
    return ref.watch(deviceRepositoryProvider).getSavedDevice();
  }

  Future<void> savePrinter(BluetoothInfo bluetoothInfo) async {
    await ref.read(deviceRepositoryProvider).saveSavedDevice(bluetoothInfo);
    ref.invalidateSelf();
    await connectPrinter(bluetoothInfo.macAdress);
    await future;
  }

  Future<void> connectPrinter(String macAddress) async {
    final isPrinterLoadingNotifer = ref.watch(
      isPrinterLoadingProvider.notifier,
    );
    isPrinterLoadingNotifer.setLoading(true);

    await PrintBluetoothThermal.disconnect;
    //reconnect printer with new mac
    await PrintBluetoothThermal.connect(macPrinterAddress: macAddress);

    isPrinterLoadingNotifer.setLoading(false);
    //invalidate printer connection status so that it will be re-fetched
    ref.invalidate(isPrinterConnectedProvider);
  }
}

@riverpod
Future<bool> isPrinterConnected(Ref ref) async {
  return await PrintBluetoothThermal.connectionStatus;
}

@riverpod
class IsPrinterLoading extends _$IsPrinterLoading {
  @override
  bool build() {
    return false;
  }

  void setLoading(bool value) => state = value;
}

@riverpod
class PrinterNotifier extends _$PrinterNotifier {
  @override
  void build() {
    return;
  }

  void initPrinter() async {
    // final savedDeviceNotifier = ref.watch(savedDeviceNotifierProvider);
    final savedDevice = await ref
        .read(savedDeviceNotifierProvider.notifier)
        .fetchSavedDevice();
    if (savedDevice != null) {
      await ref
          .read(savedDeviceNotifierProvider.notifier)
          .connectPrinter(savedDevice.deviceMAC);
    }
  }

  void printReceipt(Reciept reciept) async {
    bool conexionStatus = await PrintBluetoothThermal.connectionStatus;
    if (conexionStatus) {
      List<int> ticket = await recipetTicket(reciept);
      await PrintBluetoothThermal.writeBytes(ticket);
    } else {
      ref.invalidate(isPrinterConnectedProvider);
    }
  }

  void printReturnReceipt(Return returnObj) async {
    bool conexionStatus = await PrintBluetoothThermal.connectionStatus;
    if (conexionStatus) {
      List<int> ticket = await returnTicket(returnObj);
      await PrintBluetoothThermal.writeBytes(ticket);
    } else {
      ref.invalidate(isPrinterConnectedProvider);
    }
  }

  void printDailyReport(DashboardSummary summary) async {
    bool conexionStatus = await PrintBluetoothThermal.connectionStatus;
    if (conexionStatus) {
      List<int> ticket = await dailyReportTicket(
        totalTransaction: summary.transactionSummary.totalSales,
        transactionCount: summary.transactionSummary.transactionCount,
        netIncome:
            summary.transactionSummary.totalSales +
            summary.returnSummary.totalUnderpaid -
            summary.expenseSummary.totalExpense,
        netCash: summary.netIncomeByCash,
        totalExpense: summary.expenseSummary.totalExpense,
        expenseCount: summary.expenseSummary.expenseCount,
        totalShopDiscount: summary.transactionSummary.totalDiscount,
        soldItemsCount: summary.transactionSummary.itemSold,
        totalReturn: summary.returnSummary.totalUnderpaid,
        returnCount: summary.returnSummary.returnCount,
        totalReturnDiscount: summary.returnSummary.totalDiscount,
      );
      await PrintBluetoothThermal.writeBytes(ticket);
    } else {
      ref.invalidate(isPrinterConnectedProvider);
    }
  }
}
