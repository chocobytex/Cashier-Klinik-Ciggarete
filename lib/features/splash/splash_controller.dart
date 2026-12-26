import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashState {
  const SplashState({this.isReady = false});

  final bool isReady;
}

final splashDelayProvider = Provider<Duration>(
  (ref) => const Duration(milliseconds: 1200),
);

final splashControllerProvider =
    NotifierProvider<SplashController, SplashState>(SplashController.new);

class SplashController extends Notifier<SplashState> {
  @override
  SplashState build() {
    final timer = Timer(ref.read(splashDelayProvider), () {
      state = const SplashState(isReady: true);
    });
    ref.onDispose(timer.cancel);
    return const SplashState();
  }
}
