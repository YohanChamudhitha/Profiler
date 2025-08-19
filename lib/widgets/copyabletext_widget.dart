import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Copyabletext extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign textAlign;
  const Copyabletext({
    super.key,
    required this.text,
    this.style,
    required this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: text));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Copied To The ClipBoard"),
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: AutoSizeText(
        maxLines: 2,
        minFontSize: 15,
        softWrap: true,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        text,
        style: style ?? const TextStyle(),
      ),
    );
  }
}
