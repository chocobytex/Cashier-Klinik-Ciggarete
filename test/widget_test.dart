import 'package:cashier_klinik_ciggarate/core/theme/app_theme.dart';
import 'package:cashier_klinik_ciggarate/features/login/login_page.dart';
import 'package:cashier_klinik_ciggarate/features/open_shift/open_shift_page.dart';
import 'package:cashier_klinik_ciggarate/features/outlet_select/outlet_select_page.dart';
import 'package:cashier_klinik_ciggarate/features/pos/pos_page.dart';
import 'package:cashier_klinik_ciggarate/features/pos/widgets/pos_product_grid_card.dart';
import 'package:cashier_klinik_ciggarate/features/pos/widgets/pos_product_list_tile.dart';
import 'package:cashier_klinik_ciggarate/features/splash/splash_page.dart';
import 'package:cashier_klinik_ciggarate/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('CashierApp renders SplashPage and navigates to LoginPage', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: CashierApp()));

    expect(find.byType(SplashPage), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('LoginPage renders Figma tablet layout elements', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          home: const LoginPage(),
        ),
      ),
    );

    expect(find.text('Masuk kasir'), findsOneWidget);
    expect(find.text('Masuk ke akun'), findsOneWidget);
    expect(find.text('Email kasir'), findsOneWidget);
    expect(find.text('Password / PIN kasir'), findsOneWidget);
    expect(find.text('Masuk untuk mulai transaksi kasir'), findsOneWidget);
    expect(find.text('Server terhubung'), findsNothing);
    expect(find.text('Masuk'), findsOneWidget);
  });

  testWidgets('LoginPage validates empty form submission', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          home: const LoginPage(),
        ),
      ),
    );

    await tester.tap(find.text('Masuk'));
    await tester.pump();

    expect(find.text('Email kasir wajib diisi'), findsOneWidget);
    expect(find.text('Password / PIN kasir wajib diisi'), findsOneWidget);
  });

  testWidgets('LoginPage toggles password visibility', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          home: const LoginPage(),
        ),
      ),
    );

    final passwordFieldBefore = tester.widget<TextField>(
      find.byType(TextField).at(1),
    );
    expect(passwordFieldBefore.obscureText, isTrue);

    await tester.tap(find.byIcon(LucideIcons.eye));
    await tester.pump();

    final passwordFieldAfter = tester.widget<TextField>(
      find.byType(TextField).at(1),
    );
    expect(passwordFieldAfter.obscureText, isFalse);
  });

  testWidgets('Full flow from Login to PosPage dashboard', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          initialRoute: '/login',
          routes: {
            '/login': (_) => const LoginPage(),
            '/outlet-select': (_) => const OutletSelectPage(),
            '/open-shift': (_) => const OpenShiftPage(),
            '/pos': (_) => const PosPage(),
          },
        ),
      ),
    );

    await tester.enterText(
      find.byType(TextField).at(0),
      'kasir@klinikcigarette.test',
    );
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.byType(OutletSelectPage), findsOneWidget);
    await tester.tap(find.text('Kaligelis'));
    await tester.pump();
    await tester.tap(find.text('Lanjut ke Buka Shift'));
    await tester.pumpAndSettle();

    expect(find.byType(OpenShiftPage), findsOneWidget);
    expect(find.text('Kaligelis · Register 1'), findsOneWidget);
    await tester.tap(find.text('Rp500rb'));
    await tester.pump();
    await tester.tap(find.text('Mulai Shift'));
    await tester.pumpAndSettle();

    expect(find.byType(PosPage), findsOneWidget);
    expect(find.text('Kaligelis • Online'), findsNothing);
    expect(find.text('Pesanan (0)'), findsOneWidget);
  });

  testWidgets('PosPage filters, switches view, and updates cart', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light,
          home: const PosPage(),
        ),
      ),
    );

    expect(find.byType(PosProductListTile), findsNWidgets(7));
    expect(find.text('Pesanan (0)'), findsOneWidget);

    await tester.tap(find.text('Sampoerna A Mild 16'));
    await tester.pump();

    expect(find.text('Pesanan (1)'), findsOneWidget);
    expect(find.text('Rp31.000'), findsWidgets);

    await tester.tap(find.text('Djarum Super 12'));
    await tester.pump();

    expect(find.text('Pesanan (1)'), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.layoutGrid));
    await tester.pump();

    expect(find.byType(PosProductGridCard), findsNWidgets(7));

    await tester.tap(find.text('Kretek'));
    await tester.pump();

    expect(find.byType(PosProductGridCard), findsNWidgets(2));
  });
}
