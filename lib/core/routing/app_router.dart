import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:viydeb_cashier_pos/core/routing/app_scaffold.dart';
import 'package:viydeb_cashier_pos/features/auth/presentation/login_page.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/reciept.dart';
import 'package:viydeb_cashier_pos/features/cashier/domain/transaction_confirmation.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/cashier_page.dart';
import 'package:viydeb_cashier_pos/features/cashier/presentation/payment_page.dart';
import 'package:viydeb_cashier_pos/features/dashboard/presentation/dashboard_page.dart';
import 'package:viydeb_cashier_pos/features/expense/presentation/expense_page.dart';
import 'package:viydeb_cashier_pos/features/member/presentation/member_page.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/printer_manager_page.dart';
import 'package:viydeb_cashier_pos/features/return/domain/return_confirmation.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/return_page.dart';
import 'package:viydeb_cashier_pos/features/return/presentation/return_payment_page.dart';
import 'package:viydeb_cashier_pos/features/transaction/presentation/transaction_detail_page.dart';

enum AppRouteEndpoint {
  cashier,
  payment,
  printerManager,
  expense,
  dashboard,
  transactionDetail,
  returnItem,
  returnItemPayment,
  member,
  login,
}

final rootNavigatorKey = GlobalKey<NavigatorState>();
final _cashierNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'cashier');
final _printerNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'printer');
final _expenseNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'expense');
final _dashboardNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'dashboard',
);
final _memberNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'member');

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/cashier',
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _cashierNavigatorKey,
            routes: [
              GoRoute(
                path: '/cashier',
                name: AppRouteEndpoint.cashier.name,
                builder: (context, state) {
                  return CashierPage();
                },
                routes: [
                  GoRoute(
                    path: 'payment',
                    name: AppRouteEndpoint.payment.name,
                    builder: (context, state) => PaymentPage(
                      transactionConfirmation:
                          state.extra as TransactionConfirmation,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _printerNavigatorKey,
            routes: [
              GoRoute(
                path: '/printer-manager',
                name: AppRouteEndpoint.printerManager.name,
                builder: (context, state) => const PrinterManagerPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _expenseNavigatorKey,
            routes: [
              GoRoute(
                path: '/expense',
                name: AppRouteEndpoint.expense.name,
                builder: (context, state) => const ExpensePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _memberNavigatorKey,
            routes: [
              GoRoute(
                path: '/member',
                name: AppRouteEndpoint.member.name,
                builder: (context, state) => MemberPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _dashboardNavigatorKey,
            routes: [
              GoRoute(
                path: '/dashboard',
                name: AppRouteEndpoint.dashboard.name,
                builder: (context, state) => const DashboardPage(),
                routes: [
                  GoRoute(
                    path: 'transactionDetail',
                    name: AppRouteEndpoint.transactionDetail.name,
                    builder: (context, state) => TransactionDetailPage(
                      transactionId: state.extra.toString(),
                    ),
                  ),
                  GoRoute(
                    path: 'returnItem',
                    name: AppRouteEndpoint.returnItem.name,
                    builder: (context, state) =>
                        ReturnPage(state.extra as Reciept),
                    routes: [
                      GoRoute(
                        path: 'returnItemPayment',
                        name: AppRouteEndpoint.returnItemPayment.name,
                        builder: (context, state) => ReturnPaymentPage(
                          returnConfirmation: state.extra as ReturnConfirmation,
                          invoiceNumber:
                              state.uri.queryParameters['invoiceNumber']!,
                          transactionId:
                              state.uri.queryParameters['transactionId']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
