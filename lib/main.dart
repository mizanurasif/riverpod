import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_demo/async_notifier_provider/async_notifier_screen.dart';
import 'package:riverpod_demo/consumer_stateful_widget/consumer_stateful.dart';
import 'package:riverpod_demo/future_provider/future_provider.dart';
import 'package:riverpod_demo/state_notifier_provider/counter_screen.dart';
import 'package:riverpod_demo/state_provider/state_provider.dart';
import 'package:riverpod_demo/static_provider/static_provider.dart';
import 'package:riverpod_demo/stream_provider/stream_provider_screen.dart';

void main() {
  runApp(
    // Adding ProviderScope enables Riverpod for the entire project
    const ProviderScope(child: MyApp()),
  );
}

class MyApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final String msg = ref.watch(staticStringProvider);
    return MaterialApp(home: AsyncGreetingScreen());
  }
}
