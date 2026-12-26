import 'package:cashier_klinik_ciggarate/core/theme/app_theme.dart';
import 'package:cashier_klinik_ciggarate/features/login/login_page.dart';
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
}
