import 'package:flutter/material.dart';

class DsDropdownButton<T> extends StatelessWidget {
  const DsDropdownButton({
    super.key,
    this.label,
    this.icon,
    this.actions,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String? label;
  final IconData? icon;
  final List<Widget>? actions;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final Function(T?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label!, style: Theme.of(context).textTheme.bodyMedium),
        Row(
          children: [
            if (icon != null) Icon(icon),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButton<T>(
                value: value,
                items: items,
                onChanged: onChanged,
              ),
            ),
            const SizedBox(width: 8),
            ...actions ?? [],
          ],
        ),
      ],
    );
  }
}
