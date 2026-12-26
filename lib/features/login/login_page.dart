import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/app_auth_layout.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import 'login_controller.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final isValid = ref.read(loginControllerProvider.notifier).submit();
    if (!isValid || !mounted) return;
    Navigator.of(context).pushReplacementNamed('/outlet-select');
  }

  Widget _buildSubtitle() {
    return Row(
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
            'Masuk untuk mulai transaksi kasir',
            style: AppTypography.body14.copyWith(color: AppColors.inkSecondary),
          ),
        ),
      ],
    );
  }

  Widget _buildForm(LoginState state) {
    final controller = ref.read(loginControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Masuk ke akun', style: AppTypography.subtitle18),
        const SizedBox(height: 6),
        Text(
          'Outlet dan register dipilih setelah berhasil masuk.',
          style: AppTypography.caption13,
        ),
        const SizedBox(height: 22),
        AppTextField(
          label: 'Email kasir',
          controller: _emailController,
          hintText: 'ayu@klinikciggarete.id',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          errorText: state.emailError,
          onChanged: controller.setEmail,
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: 'Password / PIN kasir',
          controller: _passwordController,
          hintText: '••••••',
          obscureText: state.obscurePassword,
          suffixIcon:
              state.obscurePassword ? LucideIcons.eye : LucideIcons.eyeOff,
          onSuffixTap: controller.toggleObscurePassword,
          textInputAction: TextInputAction.done,
          errorText: state.passwordError,
          onChanged: controller.setPassword,
          onSubmitted: (_) => _handleSubmit(),
        ),
        const SizedBox(height: 22),
        AppButton(
          label: 'Masuk',
          variant: AppButtonVariant.primary,
          expand: true,
          isLoading: state.isSubmitting,
          onPressed: _handleSubmit,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginControllerProvider);

    return AppAuthLayout(
      title: 'Masuk kasir',
      subtitle: _buildSubtitle(),
      form: _buildForm(state),
    );
  }
}
