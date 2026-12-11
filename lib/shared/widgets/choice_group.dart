import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/option.dart';

/// Etiqueta de campo con asterisco opcional y mensaje de error bajo el grupo.
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key, this.required = false, this.error});

  final String text;
  final bool required;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: text,
            children: [
              if (required)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: theme.colorScheme.error),
                ),
            ],
          ),
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              error!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }
}

/// Seleccion unica con chips grandes.
class SingleChoice extends StatelessWidget {
  const SingleChoice({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.required = false,
    this.error,
  });

  final String label;
  final List<Option> options;
  final String? value;
  final ValueChanged<String> onChanged;
  final bool required;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, required: required, error: error),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final o in options)
              ChoiceChip(
                label: Text(o.label),
                selected: o.value == value,
                showCheckmark: false,
                onSelected: (_) => onChanged(o.value),
              ),
          ],
        ),
      ],
    );
  }
}

/// Seleccion multiple. Si hay un valor "ninguno", es excluyente con los demas.
class MultiChoice extends StatelessWidget {
  const MultiChoice({
    super.key,
    required this.label,
    required this.options,
    required this.values,
    required this.onChanged,
    this.noneValue,
    this.required = false,
    this.error,
  });

  final String label;
  final List<Option> options;
  final List<String> values;
  final ValueChanged<List<String>> onChanged;
  final String? noneValue;
  final bool required;
  final String? error;

  void _toggle(String v) {
    final next = [...values];
    if (next.contains(v)) {
      next.remove(v);
    } else if (v == noneValue) {
      next
        ..clear()
        ..add(v);
    } else {
      next
        ..remove(noneValue)
        ..add(v);
    }
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, required: required, error: error),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final o in options)
              FilterChip(
                label: Text(o.label),
                selected: values.contains(o.value),
                onSelected: (_) => _toggle(o.value),
              ),
          ],
        ),
      ],
    );
  }
}
