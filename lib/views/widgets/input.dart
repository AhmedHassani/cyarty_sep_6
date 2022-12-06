import 'package:cyarty/config/constant.dart';
import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  final FocusNode node;
  final TextEditingController textEditingController;
  final String? Function(String? z) myFunction;
  final String hint;
  final IconData iconData;
  final int? maxLines;
  final TextInputType? textInputType;
  const CustomInput(
    {
    super.key,
    this.maxLines,
    this.textInputType,
    required this.node,
    required this.textEditingController,
    required this.myFunction,
    required this.hint,
    required this.iconData,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        focusNode: node,
        controller: textEditingController,
        keyboardType: textInputType ?? TextInputType.text,
        validator: myFunction,
        style: const TextStyle(color: Colors.grey, fontSize: 16),
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(
            iconData,
            color: Colors.grey,
            size: 24,
          ),
          filled: true, //<
          fillColor: Colors.white,
          focusColor: Colors.white,
          border: outline,
          enabledBorder: outline,
          errorBorder: outline,
          focusedBorder: outline,
          disabledBorder: outline,
        ),
        onEditingComplete: () {
          node.unfocus();
        },
        onFieldSubmitted: (value) {
          node.unfocus();
        },
        onSaved: (newValue) {
          node.unfocus();
        });
  }
}
