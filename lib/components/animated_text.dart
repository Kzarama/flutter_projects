import 'package:flutter/material.dart';
import 'package:maps_flutter/pages/counter_provider_inherited_widget.dart';

class AnimatedText extends StatelessWidget {
  const AnimatedText({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProvider = CounterProvider.of(context);

    return Center(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Text(
          key: UniqueKey(),
          counterProvider.counter.toString(),
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
