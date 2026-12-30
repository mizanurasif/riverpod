import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_demo/future_provider/fake_api.dart';
import 'package:riverpod_demo/future_provider/future_provider.dart';

class GreetingAsyncnotifier extends AsyncNotifier<String> {
  @override
  FutureOr<String> build() async {
    return await ref.read(fakeApiProvider).fetchGreeting();
  }

  Future<void> refreshGreeting() async {
    //await AsyncValue.guard(() => ref.read(fakeApiProvider).fetchGreeting());
    
    try {
      state = const AsyncValue.loading();
      final value = await ref.read(fakeApiProvider).fetchGreeting();
      state = AsyncValue.data(value);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    } 
  }
}
