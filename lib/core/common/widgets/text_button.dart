// Text button widget
import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({
    required this.text,
    required this.theme,
    super.key,
    this.textAlign,
    this.softWrap,
    this.textOverflow,
    this.maxLines,
  });

  final String text;
  final TextStyle theme;
  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? textOverflow;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      style: theme,
      text,
      maxLines: maxLines,
      softWrap: softWrap,
      textAlign: textAlign,
      overflow: textOverflow,
    );
  }
}
