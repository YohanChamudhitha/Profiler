import 'package:flutter/material.dart';

class TextfieldType extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final String text;
  final ValueChanged<String> onChanged;
  const TextfieldType({
    super.key,
    required this.hintText,
    required this.controller,
    required this.text,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: TextStyle(fontSize: 19)),
          TextField(
            controller: controller,
            onChanged: onChanged,
            maxLines: null,
            minLines: 1,
            style: TextStyle(fontSize: 20),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              hintText: hintText,
            ),
          ),
        ],
      ),
    );
  }
}
