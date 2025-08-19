import 'package:flutter/material.dart';
import 'copyabletext_widget.dart';

class ContactWidget extends StatelessWidget {
  final String text;
  final TextAlign textAlign;
  final IconData icon;

  const ContactWidget({
    super.key,
    required this.text,
    required this.textAlign,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.purpleAccent),
        const SizedBox(width: 10),
        Flexible(
          child: Copyabletext(
            text: text.isNotEmpty ? text : 'Not provided',
            style: const TextStyle(fontSize: 20, color: Colors.white),
            textAlign: textAlign,
          ),
        ),
      ],
    );
  }
}
