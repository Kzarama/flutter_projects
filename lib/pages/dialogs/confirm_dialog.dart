import 'package:flutter/material.dart';

Future<bool> showConfirmDialog(
  BuildContext context, {
  String title = '',
}) async {
  final response = await showDialog<bool>(
    context: context,
    barrierColor: const Color(0x5FFF5B0F),
    builder: (context) => DialogContent(title: title),
  );

  return response ?? false;
}

class DialogContent extends StatelessWidget {
  final String title;

  const DialogContent({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w900),
      ),
      actionsAlignment: MainAxisAlignment.center,
      alignment: Alignment.center,
      backgroundColor: const Color.fromARGB(255, 8, 0, 117),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      actions: [
        MaterialButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Confirm'),
        ),
        MaterialButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
