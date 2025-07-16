import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool('darkMode') ?? false;
      _language = prefs.getString('language') ?? 'es';
      _fontSize = prefs.getDouble('fontSize') ?? 16;
    });
  }

  _savePreferences(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    }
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
                _savePreferences('darkMode', darkMode);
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
                  _savePreferences('language', language);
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
                _savePreferences('fontSize', fontSize);
              }),
            ),
          ],
        ),
      ),
    );
  }
}
