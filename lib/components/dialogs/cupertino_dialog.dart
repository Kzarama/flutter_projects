import 'package:flutter/cupertino.dart';

Future<bool> showConfirmDialogCupertino(BuildContext context) async {
  final response = await showCupertinoDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (context) => CupertinoAlertDialog(
      title: const Text('Cupertino alert'),
      content: const Text('Content'),
      actions: [
        CupertinoDialogAction(
          child: const Text('Ok'),
          onPressed: () => Navigator.pop(context, true),
        ),
        CupertinoDialogAction(
          child: const Text('Cancel'),
          onPressed: () => Navigator.pop(context, false),
        ),
      ],
    ),
  );
  return response ?? false;
}
