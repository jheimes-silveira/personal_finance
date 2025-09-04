import 'package:flutter/material.dart';
import 'package:shared/shared.dart';


class CurrencyTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final String? hint;
  final String? errorText;
  final bool enabled;
  final ValueChanged<double>? onChanged;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onSubmitted;

  const CurrencyTextField({
    Key? key,
    required this.controller,
    this.label,
    this.hint,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.focusNode,
    this.textInputAction,
    this.onEditingComplete,
    this.onSubmitted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      keyboardType: TextInputType.number,
      textInputAction: textInputAction,
      onEditingComplete: onEditingComplete,
      onSubmitted: onSubmitted,
      inputFormatters: [
        UtilFormatters.currencyInputFormatter,
      ],
      decoration: InputDecoration(
        labelText: label,
        hintText: hint ?? '0,00',
        errorText: errorText,
        border: const OutlineInputBorder(),
      ),
      onChanged: (value) {
        if (onChanged != null) {
          final double numericValue = UtilFormatters.parseCurrency(value);
          onChanged!(numericValue);
        }
      },
    );
  }
}
