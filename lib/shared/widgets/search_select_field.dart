import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/option.dart';

/// Campo que abre una hoja con buscador (cantones, parroquias). Funciona offline.
class SearchSelectField extends StatelessWidget {
  const SearchSelectField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.errorText,
    this.enabled = true,
    this.disabledHint,
    this.icon = Icons.place_outlined,
  });

  final String label;
  final List<Option> options;
  final String? value;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final bool enabled;
  final String? disabledHint;
  final IconData icon;

  String? get _selectedLabel {
    for (final o in options) {
      if (o.value == value) return o.label;
    }
    return null;
  }

  Future<void> _open(BuildContext context) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) =>
          _SearchSheet(title: label, options: options, selected: value),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final text = _selectedLabel;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: enabled ? () => _open(context) : null,
      child: InputDecorator(
        isEmpty: text == null,
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          enabled: enabled,
          prefixIcon: Icon(icon),
          suffixIcon: const Icon(Icons.arrow_drop_down_rounded),
          hintText: enabled ? null : disabledHint,
        ),
        child: Text(text ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}

class _SearchSheet extends StatefulWidget {
  const _SearchSheet({
    required this.title,
    required this.options,
    required this.selected,
  });

  final String title;
  final List<Option> options;
  final String? selected;

  @override
  State<_SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends State<_SearchSheet> {
  String _query = '';

  static String _norm(String s) => s
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ñ', 'n');

  @override
  Widget build(BuildContext context) {
    final q = _norm(_query);
    final items = widget.options
        .where((o) => _norm(o.label).contains(q))
        .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: TextField(
                autofocus: false,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Buscar ${widget.title.toLowerCase()}',
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final o = items[i];
                  final selected = o.value == widget.selected;
                  return ListTile(
                    title: Text(
                      o.label,
                      style: TextStyle(
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    trailing: selected
                        ? Icon(
                            Icons.check_circle,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () => Navigator.pop(context, o.value),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
