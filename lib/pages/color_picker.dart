import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';
import 'package:maps_flutter/pages/dialogs/back.dart';

class ColorPicker extends StatelessWidget {
  const ColorPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) {
          return;
        }
        final bool shouldPop = await showBackDialog(context) ?? false;
        if (context.mounted && shouldPop) {
          Navigator.pop(context);
        }
      },
      child: Layout(
        title: 'Color picker',
        child: ListView.builder(
          itemCount: Colors.primaries.length,
          itemBuilder: (_, index) {
            final Color color = Colors.primaries[index];
            return GestureDetector(
              onTap: () => Navigator.pop(context, color),
              child: Container(
                width: double.infinity,
                height: 50,
                color: color,
              ),
            );
          },
        ),
      ),
    );
  }
}
