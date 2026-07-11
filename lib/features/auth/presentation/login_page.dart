import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/filled_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/features/auth/data/dto/store.dart';
import 'package:viydeb_cashier_pos/features/auth/data/repository/saved_store_repository.dart';
import 'package:viydeb_cashier_pos/features/auth/data/repository/store_repository.dart';
import 'package:viydeb_cashier_pos/features/auth/presentation/notifier/auth_service_provider.dart';
import 'package:viydeb_cashier_pos/features/auth/presentation/notifier/auth_state_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController(text: "kasir");
  final _passwordController = TextEditingController(text: "123123");
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _showStoreDialog(context, ref);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final authService = ref.watch(authServiceProvider);
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;

    if (extra?['error'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showMessage(context);
        context.go('/login');
      });
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 240.0,
            vertical: 120.0,
          ),
          child: Container(
            padding: const EdgeInsets.all(32.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(
                color: Theme.of(context).colorScheme.secondaryFixed,
                width: 2.0,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Pelangi Baby Shop Gombong",
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Login Sistem Kasir",
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Theme.of(context).colorScheme.inverseSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Username'),
                ),
                TextField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  obscureText: _obscurePassword,
                ),
                const SizedBox(height: 32),
                FilledButtonFull(
                  text: authState.isLoading
                      ? CustomProgressIndicator(
                          color: Theme.of(context).colorScheme.surface,
                        )
                      : labelLargeText("Login"),
                  onPressed: () async {
                    final success = await ref
                        .read(authNotifierProvider.notifier)
                        .login(_emailController.text, _passwordController.text);
                    if (success) {
                      final userHasCashierRole = await authService
                          .haveCashierAccess();
                      if (userHasCashierRole) {
                        context.goNamed(AppRouteEndpoint.cashier.name);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                titleMediumText("Akses Ditolak"),
                                verticalMargin2XS(),
                                bodyMediumText(
                                  "Anda tidak memiliki akses ke kasir.",
                                ),
                              ],
                            ),
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.error,
                          ),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              titleMediumText("Gagal Login"),
                              verticalMargin2XS(),
                              bodyMediumText("Username atau password salah."),
                            ],
                          ),
                          backgroundColor: Theme.of(context).colorScheme.error,
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleMediumText("Peringatan"),
            verticalMargin2XS(),
            bodyMediumText("Sesi telah berakhir, silakan masuk kembali."),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  Future<Store?> _showStoreSelectionDialog({
    required BuildContext context,
    required List<Store> stores,
    String title = 'Pilih Toko Tempat Tablet Ini Digunakan',
  }) async {
    Store? selectedStore;

    return showDialog<Store>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: titleLargeText(title),
          content: DropdownButtonFormField<Store>(
            initialValue: selectedStore,
            hint: bodyMediumText('Pilih Toko'),
            items: stores.map((store) {
              return DropdownMenuItem<Store>(
                value: store,
                child: bodyMediumText(store.name),
              );
            }).toList(),
            onChanged: (value) {
              selectedStore = value;
            },
          ),
          actions: [
            FilledButtonFull(
              text: labelMediumText("Konfirm"),
              onPressed: () => Navigator.pop(context, selectedStore),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showStoreDialog(BuildContext context, WidgetRef ref) async {
    final savedStoreRepository = await ref
        .read(savedStoreRepositoryProvider)
        .getSavedStore();
    if (savedStoreRepository == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final storesResponse = await ref
            .read(storeRepositoryProvider)
            .fetchStores();
        final selectedStore = await _showStoreSelectionDialog(
          context: context,
          stores: storesResponse.stores!,
        );
        if (selectedStore != null) {
          await ref.read(savedStoreRepositoryProvider).saveStore(selectedStore);
        }
      });
    }
  }
}
