# viydeb_cashier_pos — Cashier App (active)

Flutter cashier/till app for Android tablets. Talks to the
[ViyDeb-POS](../../ViyDeb-POS/CLAUDE.md) API — see the
[monorepo overview](../../CLAUDE.md).

**This is the active cashier codebase.** It was forked from the legacy
[ViyDeb-Cashier-POS](../../ViyDeb-Cashier-POS/CLAUDE.md) (package `cashier_pos_pelangibs`)
and renamed to `viydeb_cashier_pos`; all new cashier feature work happens here going
forward, with additional features layered on top of the ported functionality. This
folder is not yet its own git repo — initialize one before making further changes if it
still isn't tracked.

## Stack

- Flutter (SDK `^3.9.2`)
- `flutter_riverpod` + `riverpod_generator`/`riverpod_annotation` for state
- `go_router` for navigation (`StatefulShellRoute.indexedStack`, one branch per bottom
  nav section — see `lib/core/routing/app_router.dart`)
- `freezed` / `json_serializable` for immutable models and JSON (de)serialization
- `dio` for HTTP
- `String.fromEnvironment` for compile-time env vars (`API_URL` — see
  `lib/env/env.dart`); run/build with `--dart-define-from-file=.env` (a `.env` file at
  project root, not committed) so the value is populated
- `flutter_secure_storage` + `shared_preferences` for local persistence
- `print_bluetooth_thermal` + `flutter_esc_pos_utils` for receipt/report printing on
  Bluetooth thermal printers
- `jwt_decoder` for reading claims out of the JWT issued by the backend

## Architecture

Feature-based, clean-architecture-ish layout under `lib/features/<feature>/`:
- `data/` — `dto/` (request/response models, often `.freezed.dart` + `.g.dart`
  generated) and `repository/` (Dio-backed repositories, Riverpod providers via
  `.g.dart`)
- `domain/` — domain models (`freezed` classes)
- `presentation/` — `*_page.dart` screens, `component/` widgets, `notifier/`
  Riverpod notifiers (state notifiers per screen/action)

Features: auth, cashier (checkout/payment/transaction confirmation), dashboard,
expense, member, printer, return, transaction.

This app owns the **sales/checkout** flow — see
[ViyDeb-POS's Domain Flows](../../ViyDeb-POS/CLAUDE.md#domain-flows) for the backend
mechanics it mirrors: the cashier page → payment page → confirmation-pane sequence maps
onto the backend's temporary/preview transaction before commit, line items snapshot
price at sale time, and totals round up to the nearest 100 (Rupiah note rounding) —
don't recompute that client-side in a way that could drift from the backend's result.

Shared code:
- `lib/common/` — reusable widgets (buttons, chips, margins, pagination bar, search
  bar, shimmers, side navbar), text styles/icons
- `lib/core/routing/` — `app_router.dart` (route table), `app_scaffold.dart` (shell
  with bottom/side nav wrapping the indexed stack)
- `lib/core/utils/` — `dio/` (Dio provider/interceptors), `bluetooth_printer/`
  (receipt, return, and daily-report ticket formatting), `shared_preferences/`,
  `states/` (empty/error state widgets)
- `lib/env/` — `String.fromEnvironment`-based API URL config

## Routes

Defined in `lib/core/routing/app_router.dart` as `AppRouteEndpoint`: `login`, `cashier`,
`payment`, `printerManager`, `expense`, `dashboard`, `transactionDetail`, `returnItem`,
`returnItemPayment`, `member`. Root shell uses `StatefulShellRoute.indexedStack` so each
main section (cashier, expense, dashboard, member, printer) keeps its own navigation
stack.

## Commands

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # regenerate freezed/json/riverpod code
flutter run --dart-define-from-file=.env
```

Any change to a `@freezed`, `@riverpod`, or `@JsonSerializable` class requires
re-running `build_runner` to update the matching `.freezed.dart`/`.g.dart` file.
`--dart-define-from-file=.env` is required (or `Env.apiUrl` resolves to an empty
string) since `lib/env/env.dart` reads `API_URL` via `String.fromEnvironment`; VS
Code launch configs in `.vscode/launch.json` already pass this flag.

## Conventions

- User-facing strings are in Indonesian.
- Lints: `package:flutter_lints/flutter.yaml` (`analysis_options.yaml`) +
  `riverpod_lint`/`custom_lint`.
- When porting a feature from the legacy app, prefer copying then adapting rather than
  re-deriving from scratch — the underlying data model and API contract are usually
  unchanged; check the legacy version's `data/dto` and `domain` first if behavior is
  unclear.

## AI tooling

- Two Flutter skills are installed project-scoped in `.agents/skills/`:
  `flutter-add-widget-test` (component-level `WidgetTester` tests) and
  `flutter-add-integration-test` (end-to-end flows via the `integration_test`
  package). Picked up automatically by Claude Code in this folder only.
- A `dart` MCP server is registered for this project (`local` scope, in
  `~/.claude.json`, not committed) via `claude mcp add --transport stdio dart -- dart
  mcp-server`. Requires Dart SDK 3.9+ (this project is on Flutter `^3.9.2`, already
  satisfies it). It exposes live-app tools (`get_widget_tree`, `tap`, `hot_reload`,
  `hot_restart`, `get_runtime_errors`, `get_app_logs`, etc.) by attaching to the Dart
  Tooling Daemon/VM service — the same debug channel `flutter run` already opens, so
  it works identically against an emulator or the real Android tablet you normally
  test on via adb. Needs an app actually running (`flutter run -d <device>`) before
  those interaction tools are useful; the MCP connection itself works without one.
