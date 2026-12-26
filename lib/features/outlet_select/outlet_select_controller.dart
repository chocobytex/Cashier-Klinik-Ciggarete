import 'package:flutter_riverpod/flutter_riverpod.dart';

class OutletOption {
  const OutletOption({
    required this.code,
    required this.name,
    required this.registers,
  });

  final String code;
  final String name;
  final List<String> registers;
}

const List<OutletOption> _defaultOutlets = [
  OutletOption(
    code: 'PGJ',
    name: 'Peganjaran',
    registers: ['Register 1', 'Register 2'],
  ),
  OutletOption(
    code: 'KLG',
    name: 'Kaligelis',
    registers: ['Register 1'],
  ),
  OutletOption(
    code: 'DWE',
    name: 'Dawe',
    registers: ['Register 1'],
  ),
  OutletOption(
    code: 'SRP',
    name: 'Sarpon',
    registers: ['Register 1'],
  ),
];

class OutletSelectState {
  const OutletSelectState({
    this.outlets = _defaultOutlets,
    this.selectedOutletCode = 'PGJ',
    this.selectedRegister = 'Register 1',
  });

  final List<OutletOption> outlets;
  final String selectedOutletCode;
  final String selectedRegister;

  OutletOption get selectedOutlet =>
      outlets.firstWhere((o) => o.code == selectedOutletCode);

  OutletSelectState copyWith({
    List<OutletOption>? outlets,
    String? selectedOutletCode,
    String? selectedRegister,
  }) {
    return OutletSelectState(
      outlets: outlets ?? this.outlets,
      selectedOutletCode: selectedOutletCode ?? this.selectedOutletCode,
      selectedRegister: selectedRegister ?? this.selectedRegister,
    );
  }
}

final outletSelectControllerProvider =
    NotifierProvider<OutletSelectController, OutletSelectState>(
  OutletSelectController.new,
);

class OutletSelectController extends Notifier<OutletSelectState> {
  @override
  OutletSelectState build() => const OutletSelectState();

  void selectOutlet(String code) {
    final outlet = state.outlets.firstWhere((o) => o.code == code);
    state = state.copyWith(
      selectedOutletCode: outlet.code,
      selectedRegister: outlet.registers.first,
    );
  }

  void selectRegister(String register) {
    state = state.copyWith(selectedRegister: register);
  }
}
