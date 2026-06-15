import 'package:flutter/material.dart';

class TagItem {
  final String id;
  final String label;
  final Color? color;
  final bool isSelected;
  final dynamic data;

  TagItem({
    required this.id,
    required this.label,
    this.color,
    this.isSelected = false,
    this.data,
  });

  TagItem copyWith({
    String? id,
    String? label,
    Color? color,
    bool? isSelected,
    dynamic data,
  }) {
    return TagItem(
      id: id ?? this.id,
      label: label ?? this.label,
      color: color ?? this.color,
      isSelected: isSelected ?? this.isSelected,
      data: data ?? this.data,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TagItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          label == other.label &&
          color == other.color &&
          isSelected == other.isSelected &&
          data == other.data;

  @override
  int get hashCode =>
      id.hashCode ^
      label.hashCode ^
      color.hashCode ^
      isSelected.hashCode ^
      data.hashCode;
}
