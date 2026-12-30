import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_demo/async_notifier_provider/async_notifier.dart';

final greetingAsyncnotifier =
    AsyncNotifierProvider<GreetingAsyncnotifier, String>(
      () => GreetingAsyncnotifier(),
    );

class AsyncGreetingScreen extends ConsumerWidget {
  const AsyncGreetingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final greetinAsync = ref.watch(greetingAsyncnotifier);
    final greetingAsyncNotifier = ref.read(greetingAsyncnotifier.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Async Notifier Demo')),
      body: Center(
        child: greetinAsync.when(
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('Error: $e'),
          data: (g) => Text(g, style: const TextStyle(fontSize: 24)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: greetingAsyncNotifier.refreshGreeting,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
