import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.loading = false,
    this.backgroundColor, // override accent if needed
  });

  final String text;
  final VoidCallback onPressed;
  final bool loading;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).elevatedButtonTheme.style;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: backgroundColor != null
            ? style?.copyWith(
          backgroundColor:
          WidgetStatePropertyAll<Color>(backgroundColor!),
        )
            : style,
        onPressed: loading ? null : onPressed,
        child: loading
            ? const SizedBox(
            width: 22, height: 22, child: CircularProgressIndicator())
            : Text(text),
      ),
    );
  }
}
