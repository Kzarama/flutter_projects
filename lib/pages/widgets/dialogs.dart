import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';
import 'package:maps_flutter/components/dialogs/bottom_sheet.dart';
import 'package:maps_flutter/components/dialogs/confirm_dialog.dart';
import 'package:maps_flutter/components/dialogs/cupertino_dialog.dart';
import 'package:maps_flutter/components/dialogs/custom_dialog.dart';

class Dialogs extends StatelessWidget {
  const Dialogs({super.key});

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'Dialogs',
      child: ListView(
        children: [
          ListTile(
            title: const Text('Show info dialog'),
            onTap: () => showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const DialogContent(),
            ),
          ),
          ListTile(
            title: const Text('Confirm dialog'),
            onTap: () async => print(
              await showConfirmDialog(context, title: 'Confirm dialog'),
            ),
          ),
          ListTile(
            title: const Text('Cupertino confirm dialog'),
            onTap: () async => print(await showConfirmDialogCupertino(context)),
          ),
          ListTile(
            title: const Text('Sheet dialog'),
            onTap: () async => print(await showBottomSheetDialog(context)),
          ),
          ListTile(
            title: const Text('Custom dialog'),
            onTap: () => (showCustomDialog(context)),
          ),
        ],
      ),
    );
  }
}

class DialogContent extends StatelessWidget {
  const DialogContent({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: const Text('data'),
      actions: [
        MaterialButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('test data'),
        ),
      ],
    );
  }
}
