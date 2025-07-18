import 'package:flutter/material.dart';

import 'package:maps_flutter/components/animated_text.dart';
import 'package:maps_flutter/pages/counter_provider_inherited_widget.dart';

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProvider = CounterProvider.of(context);

    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: counterProvider.color,
        shape: BoxShape.circle,
      ),
      child: const AnimatedText(),
    );
  }
}
