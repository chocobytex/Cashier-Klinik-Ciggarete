import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import 'splash_controller.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<SplashState>(splashControllerProvider, (prev, next) {
      if (next.isReady) {
        Navigator.of(context).pushReplacementNamed('/login');
      }
    });

    return const Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
    );
  }
}
