import 'package:flutter/material.dart';

Future<void> showCustomDialog(BuildContext context) {
  return showDialog(context: context, builder: (_) => const _CustomDialog());
}

class _CustomDialog extends StatelessWidget {
  const _CustomDialog();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        borderRadius: BorderRadius.circular(15),
        child: SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ),
              const Text('Custom modal', style: TextStyle(fontSize: 30)),
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Icon(
                  Icons.emoji_emotions_outlined,
                  color: Colors.red,
                  size: 50,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
