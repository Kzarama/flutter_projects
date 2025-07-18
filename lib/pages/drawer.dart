import 'package:flutter/material.dart';
import 'package:maps_flutter/extensions/screen_extension.dart';
import 'package:maps_flutter/routes.dart';

class MyDrawer extends StatelessWidget {
  final String textParam;
  const MyDrawer({super.key, required this.textParam});

  @override
  Widget build(BuildContext context) {
    final screenSize = context.screenSize;

    return Scaffold(
      appBar: AppBar(title: const Text('Drawer')),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue, Colors.red],
                ),
              ),
              child: const SafeArea(
                bottom: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(
                        'https://static.wikia.nocookie.net/southpark/images/6/6f/KennyMcCormick.png',
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Juan Pérez',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'juan@ejemplo.com',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  ListTile(
                    leading: const Icon(Icons.home),
                    title: const Text('Inicio'),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: const Text('Configuración'),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),

            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.all(16),
                child: const Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 16),
                    Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      onDrawerChanged: (isOpened) => print(isOpened),
      endDrawer: Drawer(
        child: ListView(
          children: const [
            UserAccountsDrawerHeader(
              accountName: Text('kz'),
              accountEmail: Text('data'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40),
              ),
              decoration: BoxDecoration(color: Colors.blue),
            ),

            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.home, size: 30),
        onPressed: () => Navigator.pushNamedAndRemoveUntil(
          context,
          Routes.home,
          (route) => false,
        ),
      ),
      body: Column(
        children: [
          Text(textParam, style: const TextStyle(fontSize: 30)),
          Center(
            child: Container(
              width: screenSize.width / 2,
              height: screenSize.height / 4,
              color: Colors.red,
              child: Text(
                'width: ${screenSize.width}\nheight: ${screenSize.height}',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
