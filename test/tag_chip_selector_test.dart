import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tag_chip_selector/tag_chip_selector.dart';

void main() {
  group('TagChipSelector', () {
    testWidgets('renders chips with correct labels', (WidgetTester tester) async {
      final items = [
        TagItem(id: '1', label: 'Tag 1'),
        TagItem(id: '2', label: 'Tag 2'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TagChipSelector(items: items),
          ),
        ),
      );

      expect(find.text('Tag 1'), findsOneWidget);
      expect(find.text('Tag 2'), findsOneWidget);
    });

    testWidgets('triggers onSelected when a chip is tapped',
        (WidgetTester tester) async {
      TagItem? selectedItem;
      final items = [
        TagItem(id: '1', label: 'Tag 1'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TagChipSelector(
              items: items,
              onSelected: (item) {
                selectedItem = item;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tag 1'));
      await tester.pump();

      expect(selectedItem, isNotNull);
      expect(selectedItem!.id, '1');
      expect(selectedItem!.isSelected, isTrue);
    });

    testWidgets('triggers onDeleted when delete icon is tapped',
        (WidgetTester tester) async {
      TagItem? deletedItem;
      final items = [
        TagItem(id: '1', label: 'Tag 1'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TagChipSelector(
              items: items,
              removable: true,
              onDeleted: (item) {
                deletedItem = item;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.cancel));
      await tester.pump();

      expect(deletedItem, isNotNull);
      expect(deletedItem!.id, '1');
    });

    testWidgets('respects multiSelect property for showing checkmark',
        (WidgetTester tester) async {
      final items = [
        TagItem(id: '1', label: 'Tag 1', isSelected: true),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TagChipSelector(
              items: items,
              multiSelect: true,
            ),
          ),
        ),
      );

      final chip = tester.widget<InputChip>(find.byType(InputChip));
      expect(chip.showCheckmark, isTrue);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TagChipSelector(
              items: items,
              multiSelect: false,
            ),
          ),
        ),
      );

      final chipSingle = tester.widget<InputChip>(find.byType(InputChip));
      expect(chipSingle.showCheckmark, isFalse);
    });
  });
}
