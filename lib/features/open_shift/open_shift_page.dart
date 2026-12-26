import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/widgets/app_amount_chip.dart';
import '../../core/widgets/app_button.dart';
import '../login/login_controller.dart';
import '../outlet_select/outlet_select_controller.dart';
import '../pos/pos_page.dart';
import 'open_shift_controller.dart';

class OpenShiftPage extends ConsumerStatefulWidget {
  const OpenShiftPage({super.key});

  @override
  ConsumerState<OpenShiftPage> createState() => _OpenShiftPageState();
}

class _OpenShiftPageState extends ConsumerState<OpenShiftPage> {
  late final TextEditingController _cashController;

  @override
  void initState() {
    super.initState();
    final initial = ref.read(openShiftControllerProvider).openingCash;
    _cashController = TextEditingController(text: formatThousands(initial));
  }

  @override
  void dispose() {
    _cashController.dispose();
    super.dispose();
  }

  void _handleCashChanged(String raw) {
    ref.read(openShiftControllerProvider.notifier).setOpeningCashFromInput(raw);
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    final formatted = digits.isEmpty
        ? ''
        : formatThousands(int.tryParse(digits) ?? 0);
    if (formatted != raw) {
      _cashController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  void _handlePresetTap(int amount) {
    ref.read(openShiftControllerProvider.notifier).selectPreset(amount);
    final formatted = formatThousands(amount);
    _cashController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  void _handleStartShift() {
    final isValid = ref.read(openShiftControllerProvider.notifier).submit();
    if (!isValid || !mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil('/pos', (_) => false);
  }

  String _presetLabel(int amount) => 'Rp${amount ~/ 1000}rb';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(openShiftControllerProvider);
    final loginState = ref.watch(loginControllerProvider);
    final outletState = ref.watch(outletSelectControllerProvider);
    final cashierName =
        loginState.email.isNotEmpty ? loginState.email : 'Ayu Pratiwi';

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: Stack(
        children: [
          const IgnorePointer(child: PosPage()),
          const Positioned.fill(
            child: ColoredBox(color: AppColors.surfaceBackdrop),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCanvas,
                      border: Border.all(
                        color: AppColors.borderPanel,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Buka shift', style: AppTypography.title24),
                              Material(
                                color: AppColors.surfaceControl,
                                borderRadius: BorderRadius.circular(9),
                                child: InkWell(
                                  onTap: () => Navigator.of(context).pop(),
                                  borderRadius: BorderRadius.circular(9),
                                  child: const SizedBox(
                                    width: 44,
                                    height: 44,
                                    child: Icon(
                                      LucideIcons.x,
                                      size: 20,
                                      color: AppColors.inkPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceSubtle,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceControl,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      alignment: Alignment.center,
                                      child: const Icon(
                                        LucideIcons.userRound,
                                        size: 18,
                                        color: AppColors.inkPrimary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            cashierName,
                                            style: AppTypography.bodyBold14,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            '${outletState.selectedOutlet.name} · ${outletState.selectedRegister}',
                                            style: AppTypography.label13
                                                .copyWith(
                                              color: AppColors.inkSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text('Kas awal', style: AppTypography.label13),
                              const SizedBox(height: 8),
                              Container(
                                height: 62,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceSelected,
                                  border: Border.all(
                                    color: AppColors.borderFocus,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    Text('Rp', style: AppTypography.amount26),
                                    Expanded(
                                      child: TextField(
                                        controller: _cashController,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        style: AppTypography.amount26,
                                        cursorColor: AppColors.actionPrimary,
                                        decoration:
                                            const InputDecoration.collapsed(
                                          hintText: '0',
                                        ),
                                        onChanged: _handleCashChanged,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (state.errorText != null) ...[
                                const SizedBox(height: 6),
                                Text(
                                  state.errorText!,
                                  style: AppTypography.helper12.copyWith(
                                    color: AppColors.inkAccent,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 9),
                              Row(
                                spacing: 8,
                                children: [
                                  for (final preset
                                      in OpenShiftController.presets)
                                    Expanded(
                                      child: AppAmountChip(
                                        label: _presetLabel(preset),
                                        selected: state.openingCash == preset,
                                        onTap: () => _handlePresetTap(preset),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            spacing: 10,
                            children: [
                              AppButton(
                                label: 'Batal',
                                variant: AppButtonVariant.outline,
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              AppButton(
                                label: 'Mulai Shift',
                                variant: AppButtonVariant.primary,
                                onPressed: _handleStartShift,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
