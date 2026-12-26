import 'package:flutter_riverpod/flutter_riverpod.dart';

const Object _unset = Object();

class LoginState {
  const LoginState({
    this.email = '',
    this.password = '',
    this.obscurePassword = true,
    this.emailError,
    this.passwordError,
    this.isSubmitting = false,
  });

  final String email;
  final String password;
  final bool obscurePassword;
  final String? emailError;
  final String? passwordError;
  final bool isSubmitting;

  LoginState copyWith({
    String? email,
    String? password,
    bool? obscurePassword,
    Object? emailError = _unset,
    Object? passwordError = _unset,
    bool? isSubmitting,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      emailError: identical(emailError, _unset)
          ? this.emailError
          : emailError as String?,
      passwordError: identical(passwordError, _unset)
          ? this.passwordError
          : passwordError as String?,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final loginControllerProvider =
    NotifierProvider<LoginController, LoginState>(LoginController.new);

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  void setEmail(String value) {
    state = state.copyWith(email: value.trim(), emailError: null);
  }

  void setPassword(String value) {
    state = state.copyWith(password: value, passwordError: null);
  }

  void toggleObscurePassword() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  bool submit() {
    String? emailError;
    String? passwordError;

    if (state.email.isEmpty) {
      emailError = 'Email kasir wajib diisi';
    } else if (!state.email.contains('@') || !state.email.contains('.')) {
      emailError = 'Format email tidak valid';
    }

    if (state.password.isEmpty) {
      passwordError = 'Password / PIN kasir wajib diisi';
    } else if (state.password.length < 4) {
      passwordError = 'Minimal 4 karakter';
    }

    state = state.copyWith(
      emailError: emailError,
      passwordError: passwordError,
    );

    return emailError == null && passwordError == null;
  }
}
