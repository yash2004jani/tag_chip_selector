import 'package:flutter/material.dart';
import 'tag_item.dart';

class TagChipSelector extends StatelessWidget {
  final List<TagItem> items;
  final ValueChanged<TagItem>? onSelected;
  final ValueChanged<TagItem>? onDeleted;
  final bool multiSelect;
  final bool removable;
  final double spacing;
  final double runSpacing;
  final TextStyle? labelStyle;
  final Color? checkmarkColor;
  final Color? deleteIconColor;
  final EdgeInsets padding;

  const TagChipSelector({
    super.key,
    required this.items,
    this.onSelected,
    this.onDeleted,
    this.multiSelect = true,
    this.removable = false,
    this.spacing = 8.0,
    this.runSpacing = 4.0,
    this.labelStyle,
    this.checkmarkColor,
    this.deleteIconColor,
    this.padding = const EdgeInsets.all(0),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Wrap(
        spacing: spacing,
        runSpacing: runSpacing,
        children: items.map((item) => _buildChip(context, item)).toList(),
      ),
    );
  }

  Widget _buildChip(BuildContext context, TagItem item) {
    final theme = Theme.of(context);
    final itemColor = item.color ?? theme.primaryColor;

    return InputChip(
      label: Text(item.label),
      labelStyle: labelStyle?.copyWith(
            color: item.isSelected ? itemColor : labelStyle?.color,
          ) ??
          TextStyle(
            color: item.isSelected ? itemColor : null,
            fontWeight: item.isSelected ? FontWeight.bold : null,
          ),
      selected: item.isSelected,
      onSelected: onSelected != null
          ? (selected) {
              onSelected!(item.copyWith(isSelected: selected));
            }
          : null,
      onDeleted: removable && onDeleted != null
          ? () {
              onDeleted!(item);
            }
          : null,
      selectedColor: itemColor.withValues(alpha: 0.12),
      checkmarkColor: checkmarkColor ?? itemColor,
      deleteIconColor: deleteIconColor ?? Colors.grey[600],
      showCheckmark: multiSelect,
      backgroundColor: theme.chipTheme.backgroundColor,
      shape: StadiumBorder(
        side: BorderSide(
          color: item.isSelected ? itemColor : Colors.transparent,
        ),
      ),
    );
  }
}
