import 'package:flutter/material.dart';

class costumFormField extends StatelessWidget {
  const costumFormField({
    super.key,
    required TextEditingController controller,
    required String lableText,
  }) : _controller = controller,
       _labelText = lableText;

  final TextEditingController _controller;
  final String _labelText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      keyboardType: TextInputType.name,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "$_labelText cont empty ";
        }
        return null;
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        label: Text(_labelText),
      ),
    );
  }
}
