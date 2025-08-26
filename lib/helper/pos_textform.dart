import 'package:flutter/material.dart';
import '../enum/pos_textformfield_enum.dart';

class PosTextForm extends StatefulWidget {
  const PosTextForm({
    super.key,
    required this.type,
    this.label,
    this.hintText,
    this.controller,
    this.textInputAction,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.prefixIcon,
  });

  final PosTextFieldType type;
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final bool enabled;
  final bool readOnly;
  final Widget? prefixIcon;

  @override
  State<PosTextForm> createState() => _PosTextFormState();
}

class _PosTextFormState extends State<PosTextForm> {
  bool _obscure = true;

  TextInputType get _keyboard => switch (widget.type) {
    PosTextFieldType.email => TextInputType.emailAddress,
    PosTextFieldType.phone => TextInputType.phone,
    _ => TextInputType.text,
  };

  String? _defaultValidator(String? v) {
    if (widget.validator != null) return widget.validator!(v);
    final t = (v ?? '').trim();

    switch (widget.type) {
      case PosTextFieldType.email:
        if (t.isEmpty) return 'Email is required';
        final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(t);
        return ok ? null : 'Please enter a valid email';
      case PosTextFieldType.password:
        if (t.length < 6) return 'Password must be at least 6 characters';
        return null;
      case PosTextFieldType.phone:
        if (t.isEmpty) return 'Phone number is required';
        if (!RegExp(r'^\d{8,}$').hasMatch(t)) return 'Enter at least 8 digits';
        return null;
      case PosTextFieldType.text:
        return t.isEmpty ? 'This field is required' : null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      controller: widget.controller,
      keyboardType: _keyboard,
      textInputAction: widget.textInputAction,
      obscureText: widget.type == PosTextFieldType.password ? _obscure : false,
      onChanged: widget.onChanged,
      validator: _defaultValidator,
      readOnly: widget.readOnly,
      enabled: widget.enabled,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.type == PosTextFieldType.password
            ? IconButton(
          onPressed: () => setState(() => _obscure = !_obscure),
          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
        )
            : null,
      ),
    );

    if (widget.label == null) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label!, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}
