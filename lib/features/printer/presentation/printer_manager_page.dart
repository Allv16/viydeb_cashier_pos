import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/icon_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/block_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/app_color.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/printer_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

class PrinterManagerPage extends ConsumerStatefulWidget {
  const PrinterManagerPage({super.key});

  @override
  ConsumerState<PrinterManagerPage> createState() => _PrinterManagerPageState();
}

class _PrinterManagerPageState extends ConsumerState<PrinterManagerPage> {
  List<BluetoothInfo?> listResult = [];
  bool isScanning = false;
  bool isBluetoothEnabled = false;

  @override
  void initState() {
    super.initState();
    _checkBluetoothStatus();
    readPairedDevice();
  }

  @override
  Widget build(BuildContext context) {
    final savedDevice = ref.watch(savedDeviceNotifierProvider);
    final isPrinterConnectedAsync = ref.watch(isPrinterConnectedProvider);
    final isPrinterLoading = ref.watch(isPrinterLoadingProvider);
    return Padding(
      padding: const EdgeInsets.only(
        right: PaddingConstants.PADDING_2XL,
        left: PaddingConstants.PADDING_2XL,
        top: PaddingConstants.PADDING_2XL,
      ),
      child: isBluetoothEnabled
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: titleLargeText(
                    "Perangkat Bluetooth",
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                verticalMarginDefault(),
                labelLargeText(
                  "Perangkat Bluetooth yang tersimpan",
                  color: Theme.of(context).colorScheme.secondary,
                ),
                bodySmallText(
                  "Perangkat yang tersimpan akan terhubung secara otomatis ketika Anda membuka aplikasi ini. Jika perangkat yang tersimpan tidak terhubung (berwarna merah), Anda dapat menekan tombol refresh untuk mencoba kembali.",
                  color: Theme.of(
                    context,
                  ).colorScheme.secondary.withOpacity(0.5),
                ),
                verticalMarginXS(),
                savedDevice.when(
                  data: (data) => data != null
                      ? ListTile(
                          tileColor:
                              !isPrinterConnectedAsync.isLoading &&
                                  isPrinterConnectedAsync.value!
                              ? Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHigh
                              : Theme.of(
                                  context,
                                ).colorScheme.error.withOpacity(0.1),
                          enabled: false,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          title: titleMediumText(
                            data.deviceName,
                            color: Theme.of(context).colorScheme.secondary
                                .withOpacity(
                                  !isPrinterConnectedAsync.isLoading &&
                                          isPrinterConnectedAsync.value!
                                      ? 0.5
                                      : 0.9,
                                ),
                          ),
                          subtitle: bodyMediumText(
                            data.deviceMAC,
                            color: Theme.of(context).colorScheme.secondary
                                .withOpacity(
                                  !isPrinterConnectedAsync.isLoading &&
                                          isPrinterConnectedAsync.value!
                                      ? 0.5
                                      : 0.9,
                                ),
                          ),
                          trailing: isPrinterLoading
                              ? CustomProgressIndicator(
                                  size: 24,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary.withOpacity(0.2),
                                )
                              : !isPrinterConnectedAsync.isLoading &&
                                    isPrinterConnectedAsync.value!
                              ? Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.success.withOpacity(0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.print_outlined,
                                      color: Theme.of(context).canvasColor,
                                    ),
                                    onPressed: printString,
                                  ),
                                )
                              : Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.error.withOpacity(0.4),
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      Icons.refresh_outlined,
                                      color: Theme.of(context).canvasColor,
                                    ),
                                    onPressed: () => {
                                      _checkBluetoothStatus(),
                                      ref
                                          .read(
                                            savedDeviceNotifierProvider
                                                .notifier,
                                          )
                                          .connectPrinter(data.deviceMAC),
                                    },
                                  ),
                                ),
                          onTap: () {},
                        )
                      : labelLargeText(
                          "Tidak ada perangkat tersimpan",
                          color: Theme.of(
                            context,
                          ).colorScheme.secondary.withOpacity(0.5),
                        ),
                  loading: () => BlockShimmer(height: 72),
                  error: (error, stackTrace) => Text('Error: $error'),
                ),
                verticalMarginDefault(),
                Divider(
                  color: Theme.of(
                    context,
                  ).colorScheme.secondary.withOpacity(0.2),
                ),
                verticalMarginDefault(),
                Row(
                  children: [
                    labelLargeText(
                      "Perangkat Bluetooth yang tersedia",
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    horizontalMarginXS(),
                    SizedBox(
                      child: iconButtonSmallRounded(
                        Icon(
                          Icons.cached,
                          color: Theme.of(context).colorScheme.secondary,
                          size: 16,
                        ),
                        onPressed: readPairedDevice,
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHigh,
                      ),
                    ),
                  ],
                ),
                bodySmallText(
                  "Jika perangkat yang Anda cari tidak ada, pastikan perangkat sudah anda hidupkan dan terhubung dengan perangkat ini. Buka pengaturan Bluetooth untuk menambahkan perangkat baru.",
                  color: Theme.of(
                    context,
                  ).colorScheme.secondary.withOpacity(0.5),
                ),
                verticalMarginDefault(),
                isScanning
                    ? Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: listResult.isEmpty
                            ? Center(
                                child: bodyMediumText(
                                  "Tidak ada perangkat terhubung",
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary.withOpacity(0.5),
                                ),
                              )
                            : ListView.builder(
                                itemCount: listResult.length,
                                itemBuilder: (context, index) {
                                  final device = listResult[index];
                                  return ListTile(
                                    title: titleSmallText(device!.name),
                                    subtitle: bodySmallText(
                                      device.macAdress,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.secondary.withOpacity(0.5),
                                    ),
                                    trailing: Container(
                                      padding: EdgeInsets.all(
                                        4,
                                      ), // Adjust padding as needed
                                      decoration: BoxDecoration(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.secondaryFixedDim,
                                        shape:
                                            BoxShape.circle, // Circular shape
                                      ),
                                      child: Icon(
                                        Icons.chevron_right,
                                        color: Colors.white, // Icon color
                                      ),
                                    ),
                                    onTap: () async {
                                      await ref
                                          .read(
                                            savedDeviceNotifierProvider
                                                .notifier,
                                          )
                                          .savePrinter(device);
                                    },
                                  );
                                },
                              ),
                      ),
              ],
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bluetooth_disabled,
                    size: 100,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  verticalMarginDefault(),
                  titleLargeText("Bluetooth tidak aktif"),
                  bodyMediumText(
                    "Silahkan aktifkan Bluetooth untuk menggunakan fitur ini. Jika Bluetooth sudah aktif, tekan tombol coba lagi.",
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                  bodyMediumText(
                    'Jika layar ini masih muncul setelah mengaktifkan Bluetooth, silahkan cek info aplikasi > perizinan > izinkan "Izin Perangkat di sekitar" > izinkan. Lalu coba lagi.',
                    color: Theme.of(
                      context,
                    ).colorScheme.secondary.withOpacity(.8),
                  ),
                  verticalMarginDefault(),
                  SizedBox(
                    child: FilledButton.icon(
                      onPressed: () => _checkBluetoothStatus(),
                      label: labelMediumText("Coba Lagi"),
                      icon: Icon(Icons.refresh_outlined),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  void readPairedDevice() async {
    setState(() {
      isScanning = true;
    });
    listResult = await PrintBluetoothThermal.pairedBluetooths;
    setState(() {
      isScanning = false;
    });
  }

  Future<void> connect() async {
    setState(() {
      isScanning = true;
    });
    await PrintBluetoothThermal.connect(
      macPrinterAddress: ref
          .watch(savedDeviceNotifierProvider)
          .asData!
          .value!
          .deviceMAC,
    );
    setState(() {
      isScanning = false;
    });
  }

  Future<void> printString() async {
    bool conexionStatus = await PrintBluetoothThermal.connectionStatus;
    if (conexionStatus) {
      List<int> ticket = await testTicket2();
      await PrintBluetoothThermal.writeBytes(ticket);
    } else {
      //desconectado
      ref.invalidate(isPrinterConnectedProvider);
      _checkBluetoothStatus();
    }
  }

  Future<List<int>> testTicket2() async {
    List<int> bytes = [];
    // Using default profile
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    //bytes += generator.setGlobalFont(PosFontType.fontA);
    bytes += generator.reset();

    //Using `ESC *`
    //bytes += generator.image(image!);

    bytes += generator.text(
      'Regular: aA bB cC dD eE fF gG hH iI jJ kK lL mM nN oO pP qQ rR sS tT uU vV wW xX yY zZ',
    );
    bytes += generator.text(
      'TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST TEST',
    );
    bytes += generator.cut();
    return bytes;
  }

  Future<void> _checkBluetoothStatus() async {
    final bool isEnabled = await PrintBluetoothThermal.bluetoothEnabled;
    setState(() {
      isBluetoothEnabled = isEnabled;
    });
  }
}
