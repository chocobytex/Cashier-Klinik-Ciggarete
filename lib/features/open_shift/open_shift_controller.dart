import 'package:flutter_riverpod/flutter_riverpod.dart';

const Object _unset = Object();

class OpenShiftState {
  const OpenShiftState({
    this.openingCash = 200000,
    this.errorText,
  });

  final int openingCash;
  final String? errorText;

  OpenShiftState copyWith({
    int? openingCash,
    Object? errorText = _unset,
  }) {
    return OpenShiftState(
      openingCash: openingCash ?? this.openingCash,
      errorText: identical(errorText, _unset)
          ? this.errorText
          : errorText as String?,
    );
  }
}

final openShiftControllerProvider =
    NotifierProvider<OpenShiftController, OpenShiftState>(
  OpenShiftController.new,
);

class OpenShiftController extends Notifier<OpenShiftState> {
  static const List<int> presets = [100000, 200000, 500000];

  @override
  OpenShiftState build() => const OpenShiftState();

  void setOpeningCashFromInput(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    final parsed = digits.isEmpty ? 0 : int.tryParse(digits) ?? 0;
    state = state.copyWith(openingCash: parsed, errorText: null);
  }

  void selectPreset(int amount) {
    state = state.copyWith(openingCash: amount, errorText: null);
  }

  bool submit() {
    if (state.openingCash < 0) {
      state = state.copyWith(errorText: 'Kas awal tidak boleh negatif');
      return false;
    }
    state = state.copyWith(errorText: null);
    return true;
  }
}
