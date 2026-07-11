import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/filled_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/features/auth/presentation/notifier/auth_service_provider.dart';
import 'package:viydeb_cashier_pos/features/auth/presentation/notifier/username_state_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({Key? key, required this.navigationShell})
    : super(key: key ?? const ValueKey('AppScaffold'));
  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // A common pattern when using bottom navigation bars is to support
      // navigating to the initial location when tapping the item that is
      // already active. This example demonstrates how to support this behavior,
      // using the initialLocation parameter of goBranch.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWithNavigationRail(
      body: navigationShell,
      currentIndex: navigationShell.currentIndex,
      onDestinationSelected: _goBranch,
    );
  }
}

class ScaffoldWithNavigationRail extends ConsumerWidget {
  final Widget body;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  const ScaffoldWithNavigationRail({
    super.key,
    required this.body,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usernameState = ref.watch(usernameStateNotifierProvider);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        top: false,
        maintainBottomViewPadding: true,
        bottom: false,
        child: Row(
          children: [
            NavigationRail(
              leading: Column(
                children: [
                  verticalMarginDefault(),
                  Icon(Icons.person_outlined),
                  SizedBox(height: 4),
                  usernameState.maybeWhen(
                    data: (username) => labelMediumText(username),
                    orElse: () => TextShimmer(width: 40),
                  ),
                ],
              ),
              destinations: [
                NavigationRailDestination(
                  icon: Icon(Icons.shopping_cart_outlined),
                  label: Text('Kasir'),
                  selectedIcon: Icon(Icons.shopping_cart_rounded),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.print_outlined),
                  selectedIcon: Icon(Icons.print_rounded),
                  label: Text('Printer'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.account_balance_wallet_outlined),
                  selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                  label: Text('Pengeluaran'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.group_outlined),
                  selectedIcon: Icon(Icons.group),
                  label: Text('Member'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.assignment_outlined),
                  selectedIcon: Icon(Icons.assignment),
                  label: Text('Dashboard'),
                ),
              ],
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () async {
                      await confirmLogout(context, ref);
                    },
                  ),
                  labelMediumText('Logout'),
                ],
              ),
              selectedIndex: currentIndex,
              useIndicator: true,
              labelType: NavigationRailLabelType.all,
              groupAlignment: 0,
              onDestinationSelected: onDestinationSelected,
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }

  Future<void> confirmLogout(BuildContext context, WidgetRef ref) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: titleLargeText('Konfirmasi Logout'),
        content: bodyMediumText('Apakah Anda yakin ingin keluar?'),
        actions: [
          FilledButtonFull(
            onPressed: () => Navigator.of(context).pop(true),
            text: labelLargeText("Logout"),
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Batal'),
            ),
          ),
        ],
      ),
    );

    if (shouldLogout == true) {
      context.go('/login');
      await ref.read(authServiceProvider).logout();
    }
  }
}
