import 'package:flutter_riverpod/legacy.dart';

final counterProvider = StateNotifierProvider<CounterNotifier, int>((_) {
  return CounterNotifier(0);
});

class CounterNotifier extends StateNotifier<int> {
  new(super.state);
  void increment() => state++;
  void decrement() => state--;
  void reset() => state = 0;
}
