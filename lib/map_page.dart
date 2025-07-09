import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapComponent extends StatefulWidget {
  const MapComponent({super.key});

  @override
  State<MapComponent> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MapComponent> {
  GoogleMapController? _controller;
  final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(3.45472, -76.5338257),
    zoom: 18,
  );

  final Set<Marker> _markers = {
    Marker(
      markerId: MarkerId('Initial'),
      position: LatLng(3.45472, -76.5338257),
      infoWindow: InfoWindow(title: 'Test'),
    ),
  };

  void addMarker(LatLng latLng) async {
    TextEditingController _textController = TextEditingController();

    String? title = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Agrega un nombre'),
          content: TextField(
            controller: _textController,
            decoration: InputDecoration(hintText: 'Marcador'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(_textController.text),
              child: Text('Guardar'),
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
    return Scaffold(
      appBar: AppBar(title: Text('Mapa')),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        onMapCreated: (controller) => _controller = controller,
        mapType: MapType.satellite,
        markers: _markers,
        onTap: (latLng) => addMarker(latLng),
      ),
    );
  }
}
