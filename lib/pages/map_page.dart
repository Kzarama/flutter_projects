import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:maps_flutter/layout.dart';

class MapComponent extends StatefulWidget {
  const MapComponent({super.key});

  @override
  State<MapComponent> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MapComponent> {
  GoogleMapController? _controller;
  CameraPosition _initialPosition = CameraPosition(
    target: LatLng(3.45472, -76.5338257),
    zoom: 18,
  );

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('Initial'),
      position: LatLng(3.45472, -76.5338257),
      infoWindow: InfoWindow(title: 'Test'),
    ),
  };

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void addMarker(LatLng latLng) async {
    TextEditingController textController = TextEditingController();

    String? title = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Agrega un nombre'),
          content: TextField(
            controller: textController,
            decoration: const InputDecoration(hintText: 'Marcador'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(textController.text),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
    if (title != null && title.isNotEmpty) {
      setState(() {
        _markers.add(
          Marker(
            markerId: MarkerId(latLng.toString()),
            position: latLng,
            infoWindow: InfoWindow(title: title),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'Mapa',
      child: GoogleMap(
        initialCameraPosition: _initialPosition,
        onMapCreated: (controller) => _controller = controller,
        mapType: MapType.satellite,
        markers: _markers,
        onTap: (latLng) => addMarker(latLng),
      ),
    );
  }
}
