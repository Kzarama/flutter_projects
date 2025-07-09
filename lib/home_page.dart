import 'package:flutter/material.dart';
import 'package:maps_flutter/map_page.dart';
import 'package:maps_flutter/store_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MapComponent()),
          ),
          child: Text('Mapa'),
        ),
        TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => StoreComponent()),
          ),
          child: Text('Store'),
        ),
      ],
    );
  }
}
