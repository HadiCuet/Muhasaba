import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'reason_icon_sheet.dart';

const _quickIcons = ['🏥', '🤒', '✈️', '👶', '📚', '😴'];
const _maxNameLength = 30;

/// Creates a reason, or renames one when [name] is given. Returns the trimmed
/// name and the icon, or null when cancelled. [takenNames] are the other
/// reasons' names as shown on screen.
Future<(String, String)?> showReasonSheet(
  BuildContext context, {
  required Set<String> takenNames,
  String? name,
  String? icon,
}) {
  return showModalBottomSheet<(String, String)>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _ReasonSheet(
      takenNames: {for (final n in takenNames) n.trim().toLowerCase()},
      name: name,
      icon: icon,
    ),
  );
}

class _ReasonSheet extends StatefulWidget {
  const _ReasonSheet({required this.takenNames, this.name, this.icon});

  final Set<String> takenNames;
  final String? name;
  final String? icon;

  @override
  State<_ReasonSheet> createState() => _ReasonSheetState();
}

class _ReasonSheetState extends State<_ReasonSheet> {
  late final _controller = TextEditingController(text: widget.name ?? '');
  late String _icon = widget.icon ?? _quickIcons.first;

  bool get _renaming => widget.name != null;
  String get _trimmed => _controller.text.trim();
  bool get _taken => widget.takenNames.contains(_trimmed.toLowerCase());
  bool get _valid => _trimmed.isNotEmpty && !_taken;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _more() async {
    final picked = await showReasonIconSheet(context, _icon);
    if (picked != null && mounted) setState(() => _icon = picked);
  }

  void _submit() {
    if (!_valid) return;
    Navigator.of(context).pop((_trimmed, _icon));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final quick = _quickIcons.contains(_icon)
        ? _quickIcons
        : [_icon, ..._quickIcons.take(_quickIcons.length - 1)];
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        20,
        0,
        20,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _renaming ? l.excusedRenameReason : l.excusedNewReason,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: !_renaming,
            maxLength: _maxNameLength,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: l.excusedName,
              border: const OutlineInputBorder(),
              errorText: _taken ? l.excusedNameTaken : null,
            ),
          ),
          const SizedBox(height: 8),
          Text(l.excusedIcon, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final icon in quick)
                ReasonIconTile(
                  icon: icon,
                  selected: icon == _icon,
                  onTap: () => setState(() => _icon = icon),
                ),
              _MoreTile(label: l.excusedMore, onTap: _more),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l.cancel),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _valid ? _submit : null,
                child: Text(_renaming ? l.save : l.excusedCreate),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        constraints: const BoxConstraints(minWidth: 44),
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.apps_rounded,
              size: 16,
              color: theme.colorScheme.primary,
            ),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
