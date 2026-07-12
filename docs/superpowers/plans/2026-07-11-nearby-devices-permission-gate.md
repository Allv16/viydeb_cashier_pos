# Nearby Devices Permission Gate Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Block app usage behind a full-screen gate on every startup until the Android 12+ "Nearby devices" Bluetooth permissions (`BLUETOOTH_SCAN`, `BLUETOOTH_CONNECT`) are granted, per
`docs/superpowers/specs/2026-07-11-nearby-devices-permission-gate-design.md`.

**Architecture:** Three layers wired bottom-up. A `NearbyDevicesPermissionRepository` wraps the `permission_handler` package calls behind a plain class exposed via a Riverpod provider (mirroring the existing `SavedDeviceRepository`/`deviceRepositoryProvider` pattern in `lib/features/printer/presentation/data/repository/saved_device_repository.dart`) — this is the seam tests substitute a fake into, since `permission_handler` talks to a real platform channel with no built-in test harness. A `NearbyDevicesPermissionNotifier` (`@Riverpod(keepAlive: true)`, mirroring `SavedDeviceNotifier`) reads the repository, combines the two permission statuses into one `NearbyDevicesPermissionStatus`, and re-checks on app resume via `WidgetsBindingObserver`. A `NearbyDevicesPermissionGate` widget watches the notifier and renders either the wrapped `child` or a full-screen rationale/settings prompt. `lib/main.dart` wires the gate in via `MaterialApp.router`'s `builder`.

**Tech Stack:** Flutter/Dart, `permission_handler` (new dependency), `flutter_riverpod` + `riverpod_generator` (`@Riverpod(keepAlive: true)`, `Provider` via `@riverpod` function), `flutter_test` (`WidgetTester`, `ProviderContainer`/`UncontrolledProviderScope`) for TDD, `go_router` (`GoRouter` for the Task 3 test's fake router), existing `Theme.of(context).colorScheme` tokens and `common/texts/text_style.dart` / `common/widgets/margins/margins.dart` helpers only.

## Global Constraints

- **Platform check uses `defaultTargetPlatform` from `package:flutter/foundation.dart`, not `dart:io Platform.isAndroid`.** The design doc names `Platform.isAndroid`, but that can't be overridden in a widget test (tests run on the host OS). `defaultTargetPlatform == TargetPlatform.android`, combined with the test-only `debugDefaultTargetPlatformOverride`, is the standard Flutter-testable equivalent and is what every task below uses and tests against.
- **All permission I/O goes through `NearbyDevicesPermissionRepository` / `nearbyDevicesPermissionRepositoryProvider`.** Neither the notifier nor the gate widget calls `Permission.*`, `.request()`, or `openAppSettings()` directly — always through the repository, so tests can override the provider with a fake.
- **`NearbyDevicesPermissionStatus` combination precedence:** if either scan or connect status `isPermanentlyDenied` → `permanentlyDenied`; else if either is not `isGranted` → `denied`; else → `granted`. Exact precedence from the design doc's Components section.
- **Denied-state button label is always "Coba Lagi".** The design doc's Flow section (step 4) states the button reads "Coba Lagi" once denied; this plan treats that as authoritative over the Components section's looser "Izinkan Akses"/"Coba Lagi" phrasing, and uses "Coba Lagi" consistently for every render of the `denied` status (including the very first one, since the auto-fired dialog appears almost immediately anyway).
- **Permanently-denied button label is "Buka Pengaturan"**, wired to the repository's `openSettings()`.
- **Auto-fired `request()` on first `denied` render happens via `WidgetsBinding.instance.addPostFrameCallback`**, never synchronously inside `build()` — Riverpod forbids mutating notifier state during a build.
- **No literal hex colors.** Reuse `Theme.of(context).colorScheme` tokens and the existing `titleLargeText`/`bodyMediumText`/`labelMediumText` helpers from `lib/common/texts/text_style.dart`, matching `lib/features/printer/presentation/printer_manager_page.dart`'s existing "Bluetooth tidak aktif" screen.
- **User-facing strings are Indonesian**, consistent with the rest of the app.
- **Android-only scope**: on any platform where `defaultTargetPlatform != TargetPlatform.android`, the gate renders `child` directly with no permission checks at all (no provider read, no repository call).

---

### Task 1: NearbyDevicesPermissionRepository + NearbyDevicesPermissionNotifier

**Files:**
- Modify: `pubspec.yaml` (add `permission_handler` dependency)
- Create: `lib/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart`
- Create: `lib/features/printer/presentation/notifier/nearby_devices_permission_notifier.dart`
- Test: `test/features/printer/presentation/notifier/nearby_devices_permission_notifier_test.dart`

**Interfaces:**
- Consumes: nothing from other tasks.
- Produces:
  - `NearbyDevicesPermissionRepository` — plain class with `Future<PermissionStatus> scanStatus()`, `Future<PermissionStatus> connectStatus()`, `Future<Map<Permission, PermissionStatus>> requestBoth()`, `Future<bool> openSettings()`. Exposed via `nearbyDevicesPermissionRepositoryProvider` (a `Provider<NearbyDevicesPermissionRepository>`).
  - `NearbyDevicesPermissionStatus` enum: `granted`, `denied`, `permanentlyDenied`.
  - `NearbyDevicesPermissionNotifier` — `@Riverpod(keepAlive: true)` `AsyncNotifier<NearbyDevicesPermissionStatus>` with public `Future<void> checkStatus()` and `Future<void> request()` methods. Exposed via `nearbyDevicesPermissionNotifierProvider`. Tasks 2 and 3 watch this provider and call these two methods; they do not need `NearbyDevicesPermissionRepository` directly except for the `openSettings()` call on the permanently-denied button.

- [ ] **Step 1: Add the `permission_handler` dependency**

Run: `flutter pub add permission_handler`
Expected: `pubspec.yaml` gains a `permission_handler: ^<version>` line under `dependencies`, and `pubspec.lock` is updated. No `AndroidManifest.xml` changes are needed — `BLUETOOTH_SCAN`/`BLUETOOTH_CONNECT` are already merged in from `print_bluetooth_thermal`'s own manifest.

- [ ] **Step 2: Write the failing tests**

Create `test/features/printer/presentation/notifier/nearby_devices_permission_notifier_test.dart`:

```dart
import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/nearby_devices_permission_notifier.dart';

class _FakeNearbyDevicesPermissionRepository
    extends NearbyDevicesPermissionRepository {
  _FakeNearbyDevicesPermissionRepository({
    required this.scan,
    required this.connect,
  });

  PermissionStatus scan;
  PermissionStatus connect;
  int requestCallCount = 0;
  Completer<void>? requestGate;

  @override
  Future<PermissionStatus> scanStatus() async => scan;

  @override
  Future<PermissionStatus> connectStatus() async => connect;

  @override
  Future<Map<Permission, PermissionStatus>> requestBoth() async {
    requestCallCount++;
    if (requestGate != null) {
      await requestGate!.future;
    }
    return {
      Permission.bluetoothScan: scan,
      Permission.bluetoothConnect: connect,
    };
  }

  @override
  Future<bool> openSettings() async => true;
}

void main() {
  ProviderContainer buildContainer(
    _FakeNearbyDevicesPermissionRepository fake,
  ) {
    final container = ProviderContainer(
      overrides: [
        nearbyDevicesPermissionRepositoryProvider.overrideWithValue(fake),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  testWidgets('resolves to granted when both scan and connect are granted', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.granted,
      connect: PermissionStatus.granted,
    );
    final container = buildContainer(fake);

    final status = await container.read(
      nearbyDevicesPermissionNotifierProvider.future,
    );

    expect(status, NearbyDevicesPermissionStatus.granted);
  });

  testWidgets('resolves to denied when either permission is merely denied', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.granted,
    );
    final container = buildContainer(fake);

    final status = await container.read(
      nearbyDevicesPermissionNotifierProvider.future,
    );

    expect(status, NearbyDevicesPermissionStatus.denied);
  });

  testWidgets(
    'resolves to permanentlyDenied when either permission is permanently denied, even if the other is merely denied',
    (tester) async {
      final fake = _FakeNearbyDevicesPermissionRepository(
        scan: PermissionStatus.permanentlyDenied,
        connect: PermissionStatus.denied,
      );
      final container = buildContainer(fake);

      final status = await container.read(
        nearbyDevicesPermissionNotifierProvider.future,
      );

      expect(status, NearbyDevicesPermissionStatus.permanentlyDenied);
    },
  );

  testWidgets('checkStatus() re-reads and updates the state', (tester) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.denied,
    );
    final container = buildContainer(fake);
    await container.read(nearbyDevicesPermissionNotifierProvider.future);

    fake.scan = PermissionStatus.granted;
    fake.connect = PermissionStatus.granted;
    await container
        .read(nearbyDevicesPermissionNotifierProvider.notifier)
        .checkStatus();

    final status = container.read(nearbyDevicesPermissionNotifierProvider);
    expect(status.value, NearbyDevicesPermissionStatus.granted);
  });

  testWidgets(
    'request() calls the repository and updates state from the result',
    (tester) async {
      final fake = _FakeNearbyDevicesPermissionRepository(
        scan: PermissionStatus.denied,
        connect: PermissionStatus.denied,
      );
      final container = buildContainer(fake);
      await container.read(nearbyDevicesPermissionNotifierProvider.future);

      fake.scan = PermissionStatus.granted;
      fake.connect = PermissionStatus.granted;
      await container
          .read(nearbyDevicesPermissionNotifierProvider.notifier)
          .request();

      expect(fake.requestCallCount, 1);
      final status = container.read(nearbyDevicesPermissionNotifierProvider);
      expect(status.value, NearbyDevicesPermissionStatus.granted);
    },
  );

  testWidgets('request() guards against overlapping concurrent calls', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.denied,
    )..requestGate = Completer<void>();
    final container = buildContainer(fake);
    await container.read(nearbyDevicesPermissionNotifierProvider.future);

    final notifier = container.read(
      nearbyDevicesPermissionNotifierProvider.notifier,
    );
    final firstCall = notifier.request();
    final secondCall = notifier.request();
    fake.requestGate!.complete();
    await firstCall;
    await secondCall;

    expect(fake.requestCallCount, 1);
  });

  testWidgets('rechecks status when the app resumes from the background', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.denied,
    );
    final container = buildContainer(fake);
    await container.read(nearbyDevicesPermissionNotifierProvider.future);

    fake.scan = PermissionStatus.granted;
    fake.connect = PermissionStatus.granted;
    container
        .read(nearbyDevicesPermissionNotifierProvider.notifier)
        .didChangeAppLifecycleState(AppLifecycleState.resumed);
    await tester.pump();

    final status = container.read(nearbyDevicesPermissionNotifierProvider);
    expect(status.value, NearbyDevicesPermissionStatus.granted);
  });
}
```

- [ ] **Step 3: Run tests to verify they fail**

Run: `flutter test test/features/printer/presentation/notifier/nearby_devices_permission_notifier_test.dart`
Expected: FAIL — neither `nearby_devices_permission_repository.dart` nor `nearby_devices_permission_notifier.dart` exists yet, so this fails to compile with "Target of URI doesn't exist" for both imports.

- [ ] **Step 4: Create the repository**

Create `lib/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart`:

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'nearby_devices_permission_repository.g.dart';

class NearbyDevicesPermissionRepository {
  const NearbyDevicesPermissionRepository();

  Future<PermissionStatus> scanStatus() => Permission.bluetoothScan.status;

  Future<PermissionStatus> connectStatus() =>
      Permission.bluetoothConnect.status;

  Future<Map<Permission, PermissionStatus>> requestBoth() =>
      [Permission.bluetoothScan, Permission.bluetoothConnect].request();

  Future<bool> openSettings() => openAppSettings();
}

@riverpod
NearbyDevicesPermissionRepository nearbyDevicesPermissionRepository(Ref ref) {
  return const NearbyDevicesPermissionRepository();
}
```

- [ ] **Step 5: Create the notifier**

Create `lib/features/printer/presentation/notifier/nearby_devices_permission_notifier.dart`:

```dart
import 'package:flutter/widgets.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart';

part 'nearby_devices_permission_notifier.g.dart';

enum NearbyDevicesPermissionStatus { granted, denied, permanentlyDenied }

NearbyDevicesPermissionStatus _combineStatus(
  PermissionStatus scan,
  PermissionStatus connect,
) {
  if (scan.isPermanentlyDenied || connect.isPermanentlyDenied) {
    return NearbyDevicesPermissionStatus.permanentlyDenied;
  }
  if (!scan.isGranted || !connect.isGranted) {
    return NearbyDevicesPermissionStatus.denied;
  }
  return NearbyDevicesPermissionStatus.granted;
}

@Riverpod(keepAlive: true)
class NearbyDevicesPermissionNotifier
    extends _$NearbyDevicesPermissionNotifier
    with WidgetsBindingObserver {
  bool _isRequesting = false;

  @override
  Future<NearbyDevicesPermissionStatus> build() async {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(this));
    return _readStatus();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState appState) {
    if (appState == AppLifecycleState.resumed) {
      checkStatus();
    }
  }

  Future<NearbyDevicesPermissionStatus> _readStatus() async {
    final repository = ref.read(nearbyDevicesPermissionRepositoryProvider);
    final scan = await repository.scanStatus();
    final connect = await repository.connectStatus();
    return _combineStatus(scan, connect);
  }

  Future<void> checkStatus() async {
    state = AsyncValue.data(await _readStatus());
  }

  Future<void> request() async {
    if (_isRequesting) return;
    _isRequesting = true;
    try {
      final repository = ref.read(nearbyDevicesPermissionRepositoryProvider);
      final results = await repository.requestBoth();
      final scan =
          results[Permission.bluetoothScan] ?? PermissionStatus.denied;
      final connect =
          results[Permission.bluetoothConnect] ?? PermissionStatus.denied;
      state = AsyncValue.data(_combineStatus(scan, connect));
    } finally {
      _isRequesting = false;
    }
  }
}
```

- [ ] **Step 6: Generate the Riverpod code**

Run: `dart run build_runner build --delete-conflicting-outputs`
Expected: generates `nearby_devices_permission_repository.g.dart` and `nearby_devices_permission_notifier.g.dart` with no errors.

- [ ] **Step 7: Run tests to verify they pass**

Run: `flutter test test/features/printer/presentation/notifier/nearby_devices_permission_notifier_test.dart`
Expected: PASS (7/7)

- [ ] **Step 8: Commit**

```bash
git add pubspec.yaml pubspec.lock lib/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart lib/features/printer/presentation/data/repository/nearby_devices_permission_repository.g.dart lib/features/printer/presentation/notifier/nearby_devices_permission_notifier.dart lib/features/printer/presentation/notifier/nearby_devices_permission_notifier.g.dart test/features/printer/presentation/notifier/nearby_devices_permission_notifier_test.dart
git commit -m "feat: add nearby devices permission repository and notifier"
```

---

### Task 2: NearbyDevicesPermissionGate widget

**Files:**
- Create: `lib/features/printer/presentation/component/nearby_devices_permission_gate.dart`
- Test: `test/features/printer/presentation/component/nearby_devices_permission_gate_test.dart`

**Interfaces:**
- Consumes: `nearbyDevicesPermissionNotifierProvider`, `NearbyDevicesPermissionStatus` (both from Task 1's `nearby_devices_permission_notifier.dart`), and `nearbyDevicesPermissionRepositoryProvider` (from Task 1's `nearby_devices_permission_repository.dart`, used only for the permanently-denied button's `openSettings()` call).
- Produces: `NearbyDevicesPermissionGate` — a `ConsumerStatefulWidget` with constructor `NearbyDevicesPermissionGate({required Widget child})`. Task 3 wraps `MaterialApp.router`'s `builder` child in this widget.

- [ ] **Step 1: Write the failing tests**

Create `test/features/printer/presentation/component/nearby_devices_permission_gate_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/component/nearby_devices_permission_gate.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/nearby_devices_permission_notifier.dart';

class _FakeNearbyDevicesPermissionRepository
    extends NearbyDevicesPermissionRepository {
  _FakeNearbyDevicesPermissionRepository({
    required this.scan,
    required this.connect,
    this.scanError,
  });

  PermissionStatus scan;
  PermissionStatus connect;
  Object? scanError;
  int requestCallCount = 0;
  int openSettingsCallCount = 0;

  @override
  Future<PermissionStatus> scanStatus() async {
    if (scanError != null) throw scanError!;
    return scan;
  }

  @override
  Future<PermissionStatus> connectStatus() async => connect;

  @override
  Future<Map<Permission, PermissionStatus>> requestBoth() async {
    requestCallCount++;
    return {
      Permission.bluetoothScan: scan,
      Permission.bluetoothConnect: connect,
    };
  }

  @override
  Future<bool> openSettings() async {
    openSettingsCallCount++;
    return true;
  }
}

ProviderContainer buildContainer(_FakeNearbyDevicesPermissionRepository fake) {
  return ProviderContainer(
    overrides: [
      nearbyDevicesPermissionRepositoryProvider.overrideWithValue(fake),
    ],
  );
}

Widget wrap(ProviderContainer container, Widget child) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(home: NearbyDevicesPermissionGate(child: child)),
  );
}

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('renders the child directly when permission is already granted', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.granted,
      connect: PermissionStatus.granted,
    );
    final container = buildContainer(fake);
    addTearDown(container.dispose);

    await tester.pumpWidget(wrap(container, const Text('Home Screen')));
    await tester.pumpAndSettle();

    expect(find.text('Home Screen'), findsOneWidget);
    expect(find.text('Izinkan Akses Perangkat di Sekitar'), findsNothing);
  });

  testWidgets(
    'renders the rationale gate and auto-fires the permission request when denied',
    (tester) async {
      final fake = _FakeNearbyDevicesPermissionRepository(
        scan: PermissionStatus.denied,
        connect: PermissionStatus.denied,
      );
      final container = buildContainer(fake);
      addTearDown(container.dispose);

      await tester.pumpWidget(wrap(container, const Text('Home Screen')));
      await tester.pumpAndSettle();

      expect(find.text('Home Screen'), findsNothing);
      expect(find.text('Izinkan Akses Perangkat di Sekitar'), findsOneWidget);
      expect(find.text('Coba Lagi'), findsOneWidget);
      expect(fake.requestCallCount, 1);
    },
  );

  testWidgets(
    'auto-fires the permission request only once per gate mount, even after status changes and returns to denied',
    (tester) async {
      final fake = _FakeNearbyDevicesPermissionRepository(
        scan: PermissionStatus.denied,
        connect: PermissionStatus.denied,
      );
      final container = buildContainer(fake);
      addTearDown(container.dispose);

      await tester.pumpWidget(wrap(container, const Text('Home Screen')));
      await tester.pumpAndSettle();
      expect(fake.requestCallCount, 1);

      fake.scan = PermissionStatus.granted;
      fake.connect = PermissionStatus.granted;
      await container
          .read(nearbyDevicesPermissionNotifierProvider.notifier)
          .checkStatus();
      await tester.pumpAndSettle();
      expect(find.text('Home Screen'), findsOneWidget);

      fake.scan = PermissionStatus.denied;
      fake.connect = PermissionStatus.denied;
      await container
          .read(nearbyDevicesPermissionNotifierProvider.notifier)
          .checkStatus();
      await tester.pumpAndSettle();

      expect(find.text('Izinkan Akses Perangkat di Sekitar'), findsOneWidget);
      expect(fake.requestCallCount, 1);
    },
  );

  testWidgets('"Coba Lagi" manually re-fires the permission request', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.denied,
    );
    final container = buildContainer(fake);
    addTearDown(container.dispose);

    await tester.pumpWidget(wrap(container, const Text('Home Screen')));
    await tester.pumpAndSettle();
    expect(fake.requestCallCount, 1);

    await tester.tap(find.text('Coba Lagi'));
    await tester.pumpAndSettle();

    expect(fake.requestCallCount, 2);
  });

  testWidgets(
    'renders "Buka Pengaturan" and opens app settings when permanently denied',
    (tester) async {
      final fake = _FakeNearbyDevicesPermissionRepository(
        scan: PermissionStatus.permanentlyDenied,
        connect: PermissionStatus.granted,
      );
      final container = buildContainer(fake);
      addTearDown(container.dispose);

      await tester.pumpWidget(wrap(container, const Text('Home Screen')));
      await tester.pumpAndSettle();

      expect(find.text('Buka Pengaturan'), findsOneWidget);

      await tester.tap(find.text('Buka Pengaturan'));
      await tester.pumpAndSettle();

      expect(fake.openSettingsCallCount, 1);
    },
  );

  testWidgets('renders the child directly on non-Android platforms', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.denied,
    );
    final container = buildContainer(fake);
    addTearDown(container.dispose);

    await tester.pumpWidget(wrap(container, const Text('Home Screen')));
    await tester.pumpAndSettle();

    expect(find.text('Home Screen'), findsOneWidget);
    expect(fake.requestCallCount, 0);
  });

  testWidgets(
    'fails open and renders the child when the permission check errors transiently',
    (tester) async {
      final fake = _FakeNearbyDevicesPermissionRepository(
        scan: PermissionStatus.denied,
        connect: PermissionStatus.denied,
        scanError: Exception('platform channel hiccup'),
      );
      final container = buildContainer(fake);
      addTearDown(container.dispose);

      await tester.pumpWidget(wrap(container, const Text('Home Screen')));
      await tester.pumpAndSettle();

      expect(find.text('Home Screen'), findsOneWidget);
      expect(find.text('Izinkan Akses Perangkat di Sekitar'), findsNothing);
    },
  );
}
```

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/features/printer/presentation/component/nearby_devices_permission_gate_test.dart`
Expected: FAIL — `nearby_devices_permission_gate.dart` doesn't exist yet, so this fails to compile with "Target of URI doesn't exist".

- [ ] **Step 3: Create the gate widget**

Create `lib/features/printer/presentation/component/nearby_devices_permission_gate.dart`:

```dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/notifier/nearby_devices_permission_notifier.dart';

class NearbyDevicesPermissionGate extends ConsumerStatefulWidget {
  final Widget child;

  const NearbyDevicesPermissionGate({super.key, required this.child});

  @override
  ConsumerState<NearbyDevicesPermissionGate> createState() =>
      _NearbyDevicesPermissionGateState();
}

class _NearbyDevicesPermissionGateState
    extends ConsumerState<NearbyDevicesPermissionGate> {
  bool _autoRequestFired = false;

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return widget.child;
    }

    final statusAsync = ref.watch(nearbyDevicesPermissionNotifierProvider);

    return statusAsync.when(
      loading: () => const _PermissionGateScaffold(
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => widget.child,
      data: (status) {
        switch (status) {
          case NearbyDevicesPermissionStatus.granted:
            return widget.child;
          case NearbyDevicesPermissionStatus.denied:
            if (!_autoRequestFired) {
              _autoRequestFired = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ref
                    .read(nearbyDevicesPermissionNotifierProvider.notifier)
                    .request();
              });
            }
            return _PermissionGateScaffold(
              child: _RationaleContent(
                icon: Icons.refresh_outlined,
                buttonLabel: 'Coba Lagi',
                onPressed: () => ref
                    .read(nearbyDevicesPermissionNotifierProvider.notifier)
                    .request(),
              ),
            );
          case NearbyDevicesPermissionStatus.permanentlyDenied:
            return _PermissionGateScaffold(
              child: _RationaleContent(
                icon: Icons.settings_outlined,
                buttonLabel: 'Buka Pengaturan',
                onPressed: () => ref
                    .read(nearbyDevicesPermissionRepositoryProvider)
                    .openSettings(),
              ),
            );
        }
      },
    );
  }
}

class _PermissionGateScaffold extends StatelessWidget {
  final Widget child;

  const _PermissionGateScaffold({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: child);
  }
}

class _RationaleContent extends StatelessWidget {
  final IconData icon;
  final String buttonLabel;
  final VoidCallback onPressed;

  const _RationaleContent({
    required this.icon,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bluetooth_searching,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
            ),
            verticalMarginDefault(),
            titleLargeText('Izinkan Akses Perangkat di Sekitar'),
            verticalMarginXS(),
            bodyMediumText(
              'Aplikasi memerlukan izin akses perangkat di sekitar untuk terhubung ke printer struk melalui Bluetooth.',
              color: Theme.of(context).colorScheme.secondary.withOpacity(.8),
            ),
            verticalMarginDefault(),
            FilledButton.icon(
              onPressed: onPressed,
              icon: Icon(icon),
              label: labelMediumText(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: Run tests to verify they pass**

Run: `flutter test test/features/printer/presentation/component/nearby_devices_permission_gate_test.dart`
Expected: PASS (7/7)

- [ ] **Step 5: Commit**

```bash
git add lib/features/printer/presentation/component/nearby_devices_permission_gate.dart test/features/printer/presentation/component/nearby_devices_permission_gate_test.dart
git commit -m "feat: add nearby devices permission gate widget"
```

---

### Task 3: Wire the gate into main.dart

**Files:**
- Modify: `lib/main.dart`
- Test: `test/main_test.dart`

**Interfaces:**
- Consumes: `NearbyDevicesPermissionGate` (Task 2), `nearbyDevicesPermissionRepositoryProvider` (Task 1, overridden in the test), `goRouterProvider` (existing, from `lib/core/routing/app_router.dart`, overridden in the test with a minimal fake router).
- Produces: `MainApp`'s `MaterialApp.router` now passes `builder: (context, child) => NearbyDevicesPermissionGate(child: child!)`.

- [ ] **Step 1: Write the failing tests**

Create `test/main_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/component/nearby_devices_permission_gate.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/data/repository/nearby_devices_permission_repository.dart';
import 'package:viydeb_cashier_pos/main.dart';

class _FakeNearbyDevicesPermissionRepository
    extends NearbyDevicesPermissionRepository {
  _FakeNearbyDevicesPermissionRepository({
    required this.scan,
    required this.connect,
  });

  PermissionStatus scan;
  PermissionStatus connect;

  @override
  Future<PermissionStatus> scanStatus() async => scan;

  @override
  Future<PermissionStatus> connectStatus() async => connect;

  @override
  Future<Map<Permission, PermissionStatus>> requestBoth() async => {
    Permission.bluetoothScan: scan,
    Permission.bluetoothConnect: connect,
  };

  @override
  Future<bool> openSettings() async => true;
}

final _testRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(path: '/home', builder: (context, state) => const Text('Routed Home')),
  ],
);

Widget wrap(_FakeNearbyDevicesPermissionRepository fake) {
  return ProviderScope(
    overrides: [
      goRouterProvider.overrideWithValue(_testRouter),
      nearbyDevicesPermissionRepositoryProvider.overrideWithValue(fake),
    ],
    child: const MainApp(),
  );
}

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('renders the routed app behind the permission gate once granted', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.granted,
      connect: PermissionStatus.granted,
    );

    await tester.pumpWidget(wrap(fake));
    await tester.pumpAndSettle();

    expect(find.byType(NearbyDevicesPermissionGate), findsOneWidget);
    expect(find.text('Routed Home'), findsOneWidget);
  });

  testWidgets('blocks the routed app behind the permission gate when denied', (
    tester,
  ) async {
    final fake = _FakeNearbyDevicesPermissionRepository(
      scan: PermissionStatus.denied,
      connect: PermissionStatus.denied,
    );

    await tester.pumpWidget(wrap(fake));
    await tester.pumpAndSettle();

    expect(find.text('Routed Home'), findsNothing);
    expect(find.text('Izinkan Akses Perangkat di Sekitar'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run tests to verify they fail**

Run: `flutter test test/main_test.dart`
Expected: FAIL — `lib/main.dart` doesn't reference `NearbyDevicesPermissionGate` yet, so `find.byType(NearbyDevicesPermissionGate)` finds nothing in the first test, and in the second test the router content renders unconditionally regardless of permission status, so "Routed Home" is found instead of the rationale text.

- [ ] **Step 3: Wire the gate into `MainApp`**

In `lib/main.dart`, add the import and pass `builder` to `MaterialApp.router`:

```dart
import 'package:viydeb_cashier_pos/core/routing/app_router.dart';
import 'package:viydeb_cashier_pos/features/printer/presentation/component/nearby_devices_permission_gate.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
```

```dart
class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        fontFamily: 'Barlow',
      ),
      routerConfig: ref.watch(goRouterProvider),
      builder: (context, child) =>
          NearbyDevicesPermissionGate(child: child!),
    );
  }
}
```

(Only the `MainApp` class changes — the top-level `main()` function is unchanged.)

- [ ] **Step 4: Run tests to verify they pass**

Run: `flutter test test/main_test.dart`
Expected: PASS (2/2)

- [ ] **Step 5: Commit**

```bash
git add lib/main.dart test/main_test.dart
git commit -m "feat: gate app startup behind nearby devices permission check"
```
