import 'package:flutter/widgets.dart';
import 'package:maps_flutter/layout.dart';
import 'package:maps_flutter/components/inputs/my_text_field.dart';

class InputsPage extends StatelessWidget {
  const InputsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Layout(title: 'Inputs', child: MyTextField());
  }
}
