import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_demo/future_provider/fake_api.dart';


final greetingFutureProvider = FutureProvider((ref) async {
  final service = ref.read(fakeApiProvider);
  return await service.fetchGreeting();
});

class GreetingScreen extends ConsumerWidget {
  const GreetingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the FutureProvider
    final greetingAsync = ref.watch(greetingFutureProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Async Greeting')),
      body: Center(
        /// Load data
        child: greetingAsync.when(
          skipLoadingOnRefresh: false,
          data: (greeting) => Text(greeting, style: TextStyle(fontSize: 24)),
          error: (errror, stackTrace) => Text(errror.toString()),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
