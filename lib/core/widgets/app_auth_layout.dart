import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'app_brand_mark.dart';

class AppAuthLayout extends StatelessWidget {
  const AppAuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.form,
    this.leftAction,
  });

  final String title;
  final Widget subtitle;
  final Widget? leftAction;
  final Widget form;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 900) {
            return Row(
              children: [
                Container(
                  width: 480,
                  height: double.infinity,
                  color: AppColors.surfaceSubtle,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 64,
                    vertical: 55,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppBrandMark(),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(title, style: AppTypography.display46),
                              const SizedBox(height: 14),
                              subtitle,
                              if (leftAction != null) ...[
                                const SizedBox(height: 14),
                                leftAction!,
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(32),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 448),
                        child: form,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          return SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 448),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppBrandMark(),
                      const SizedBox(height: 28),
                      Text(title, style: AppTypography.display46),
                      const SizedBox(height: 10),
                      subtitle,
                      if (leftAction != null) ...[
                        const SizedBox(height: 12),
                        leftAction!,
                      ],
                      const SizedBox(height: 32),
                      form,
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
