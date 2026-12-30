import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_demo/stream_provider/fake_stream_service.dart';

final TickerProvider = StreamProvider((ref) {
  final service = ref.read(timerServiceProvider);
  return service.tickWithError();
}, retry: (retryCount, error) => null);

class TimerScreen extends ConsumerWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tickAsync = ref.watch(TickerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Live Timer')),
      body: Center(
        child: tickAsync.when(
          data: (count) =>
              Text('Second Elapsed: $count', style: TextStyle(fontSize: 24)),
          error: (errror, stackTrace) => Text(errror.toString()),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
