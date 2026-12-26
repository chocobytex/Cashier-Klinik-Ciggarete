import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/login/login_page.dart';
import 'features/open_shift/open_shift_page.dart';
import 'features/outlet_select/outlet_select_page.dart';
import 'features/pos/pos_page.dart';
import 'features/splash/splash_page.dart';

void main() {
  runApp(const ProviderScope(child: CashierApp()));
}

class CashierApp extends StatelessWidget {
  const CashierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cashier Klinik Ciggarate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/splash',
      routes: {
        '/splash': (_) => const SplashPage(),
        '/login': (_) => const LoginPage(),
        '/outlet-select': (_) => const OutletSelectPage(),
        '/open-shift': (_) => const OpenShiftPage(),
        '/pos': (_) => const PosPage(),
      },
    );
  }
}
