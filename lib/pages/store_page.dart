import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';
import 'package:maps_flutter/pages/consts/store.dart';
import 'package:maps_flutter/store_service.dart';

class StoreComponent extends StatefulWidget {
  const StoreComponent({super.key});

  @override
  State<StoreComponent> createState() => _StoreComponentState();
}

class _StoreComponentState extends State<StoreComponent> {
  bool _darkMode = false;
  String _language = 'es';
  double _fontSize = 16;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  _loadPreferences() {
    setState(() async {
      _darkMode = await StoreService.getStore<bool>(Store.darkMode, false);
      _language = await StoreService.getStore<String>(Store.language, 'es');
      _fontSize = await StoreService.getStore<double>(Store.fontSize, 16);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'Configuración',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Modo oscuro'),
              value: _darkMode,
              onChanged: (darkMode) => setState(() {
                _darkMode = darkMode;
                StoreService.setStore(Store.darkMode, darkMode);
              }),
            ),
            DropdownButtonFormField(
              value: _language,
              items: const [
                DropdownMenuItem(value: 'es', child: Text('Español')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (language) {
                if (language != null) {
                  setState(() => _language = language);
                  StoreService.setStore(Store.language, language);
                }
              },
              decoration: const InputDecoration(label: Text('Idioma')),
            ),
            Text('Tamaño de la fuente ${_fontSize.toStringAsFixed(0)}'),
            Slider(
              min: 14,
              max: 24,
              value: _fontSize,
              onChanged: (fontSize) => setState(() {
                _fontSize = fontSize;
                StoreService.setStore(Store.fontSize, fontSize);
              }),
            ),
          ],
        ),
      ),
    );
  }
}
