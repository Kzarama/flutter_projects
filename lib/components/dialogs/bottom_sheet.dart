import 'package:flutter/material.dart';

Future<String> showBottomSheetDialog(BuildContext context) async {
  final response = await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 300),
    builder: (context) => Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ).copyWith(bottom: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('Photos'),
            leading: const Icon(Icons.photo),
            onTap: () => Navigator.pop(context, 'Photos'),
          ),
          ListTile(
            title: const Text('Music'),
            leading: const Icon(Icons.music_note),
            onTap: () => Navigator.pop(context, 'Music'),
          ),
          ListTile(
            title: const Text('Video'),
            leading: const Icon(Icons.videocam_rounded),
            onTap: () => Navigator.pop(context, 'Video'),
          ),
        ],
      ),
    ),
  );
  return response ?? '';
}
