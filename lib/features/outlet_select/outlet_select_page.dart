import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_auth_layout.dart';
import '../../core/widgets/app_button.dart';
import '../login/login_controller.dart';
import 'outlet_select_controller.dart';
import 'widgets/outlet_card.dart';

class OutletSelectPage extends ConsumerWidget {
  const OutletSelectPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(outletSelectControllerProvider);
    final controller = ref.read(outletSelectControllerProvider.notifier);
    final loginState = ref.watch(loginControllerProvider);

    final cashierLabel = loginState.email.isNotEmpty
        ? '${loginState.email} · Kasir'
        : 'Ayu Pratiwi · Kasir';

    final outlets = state.outlets;

    return AppAuthLayout(
      title: 'Pilih outlet',
      subtitle: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            LucideIcons.store,
            size: 18,
            color: AppColors.inkSecondary,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              cashierLabel,
              style: AppTypography.body14.copyWith(
                color: AppColors.inkSecondary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      leftAction: InkWell(
        onTap: () => Navigator.of(context).pushReplacementNamed('/login'),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              const Icon(
                LucideIcons.arrowLeft,
                size: 15,
                color: AppColors.inkAccent,
              ),
              Text(
                'Ganti akun kasir',
                style: AppTypography.label13.copyWith(
                  color: AppColors.inkAccent,
                ),
              ),
            ],
          ),
        ),
      ),
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Pilih outlet', style: AppTypography.subtitle18),
          const SizedBox(height: 10),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: OutletCard(
                  name: outlets[0].name,
                  selected: state.selectedOutletCode == outlets[0].code,
                  onTap: () => controller.selectOutlet(outlets[0].code),
                ),
              ),
              Expanded(
                child: OutletCard(
                  name: outlets[1].name,
                  selected: state.selectedOutletCode == outlets[1].code,
                  onTap: () => controller.selectOutlet(outlets[1].code),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: OutletCard(
                  name: outlets[2].name,
                  selected: state.selectedOutletCode == outlets[2].code,
                  onTap: () => controller.selectOutlet(outlets[2].code),
                ),
              ),
              Expanded(
                child: OutletCard(
                  name: outlets[3].name,
                  selected: state.selectedOutletCode == outlets[3].code,
                  onTap: () => controller.selectOutlet(outlets[3].code),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text('Register', style: AppTypography.label13),
          const SizedBox(height: 8),
          Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 13),
            decoration: BoxDecoration(
              color: AppColors.surfaceCanvas,
              border: Border.all(color: AppColors.borderDefault, width: 1),
              borderRadius: BorderRadius.circular(9),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: state.selectedRegister,
                dropdownColor: AppColors.surfaceCanvas,
                icon: const Icon(
                  LucideIcons.chevronDown,
                  size: 18,
                  color: AppColors.inkSecondary,
                ),
                style: AppTypography.body14,
                items: [
                  for (final reg in state.selectedOutlet.registers)
                    DropdownMenuItem<String>(
                      value: reg,
                      child: Text(reg, style: AppTypography.body14),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    controller.selectRegister(value);
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 22),
          AppButton(
            label: 'Lanjut ke Buka Shift',
            expand: true,
            onPressed: () => Navigator.of(context).pushNamed('/open-shift'),
          ),
        ],
      ),
    );
  }
}
