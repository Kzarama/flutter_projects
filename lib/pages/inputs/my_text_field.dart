import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:maps_flutter/pages/consts/countries.dart';
import 'package:maps_flutter/pages/models/country.dart';

class MyTextField extends StatefulWidget {
  const MyTextField({super.key});

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  late final List<Country> _countries;
  String _query = '';
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _countries = countries.map((e) => Country.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    late final List<Country> filteredList;
    if (_query.isEmpty) {
      filteredList = _countries;
    } else {
      filteredList = _countries
          .where(
            (country) =>
                country.name.toLowerCase().contains(_query.toLowerCase()),
          )
          .toList();
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: TextField(
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]*')),
            ],
            controller: _controller,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () {
                  _controller.text = '';
                  _query = '';
                  FocusScope.of(context).unfocus();
                },
                icon: const Icon(Icons.close),
              ),
              label: const Text('Buscar'),
              hintText: 'Pais',
            ),
            onChanged: (value) => setState(() => _query = value),
            onSubmitted: (value) => null,
          ),
        ),
        Expanded(
          child: ListView.builder(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            itemBuilder: (_, index) =>
                ListTile(title: Text(filteredList[index].name), onTap: () {}),
            itemCount: filteredList.length,
          ),
        ),
      ],
    );
  }
}
