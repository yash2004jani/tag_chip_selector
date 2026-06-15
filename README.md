# Tag Chip Selector

A powerful and easy-to-use Flutter package for a flexible tag/chip selection experience with support for multi-select, removable chips, and dynamic colors.

Easily implement a professional tag selection UI with support for:

*   **Multi-select**: Toggle selection of multiple items with built-in checkmark support.
*   **Removable Chips**: Integrated delete icon for easy item removal.
*   **Dynamic Colors**: Assign unique colors to each tag for highlighting and text.
*   **Responsive Layout**: Automatically flows chips to the next line using a `Wrap` widget.

## Features

✅ **Multi-select**: Supports both single and multi-selection logic.
✅ **Removable**: Integrated callback for deleting tags.
✅ **Dynamic Colors**: Customizable colors for background, border, and text.
✅ **Customizable UI**: Support for custom text styles and spacing.
✅ **Lightweight & Fast**: Optimized for smooth performance in any list or form.

## Preview
![tag selectore.gif](asset/tag%20selectore.gif)

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  tag_chip_selector:
    path: https://github.com/Excelsior-Technologies-Community/flutter_tag_chip_selector/tree/stgies
```

Run:

```bash
flutter pub get
```

## Import

```dart
import 'package:tag_chip_selector/tag_chip_selector.dart';
```

## Basic Usage

### Multi-select and Removable

```dart
TagChipSelector(
  items: _tags,
  removable: true,
  onSelected: (item) {
    setState(() {
      final index = _tags.indexWhere((t) => t.id == item.id);
      if (index != -1) {
        _tags[index] = item;
      }
    });
  },
  onDeleted: (item) {
    setState(() {
      _tags.removeWhere((t) => t.id == item.id);
    });
  },
)
```

### Single Select

```dart
TagChipSelector(
  items: _tags,
  multiSelect: false,
  onSelected: (item) {
    setState(() {
      for (int i = 0; i < _tags.length; i++) {
        if (_tags[i].id == item.id) {
          _tags[i] = item;
        } else if (item.isSelected) {
          _tags[i] = _tags[i].copyWith(isSelected: false);
        }
      }
    });
  },
)
```

## Full Example

```dart
import 'package:flutter/material.dart';
import 'package:tag_chip_selector/tag_chip_selector.dart';

class MyTagPage extends StatefulWidget {
  @override
  _MyTagPageState createState() => _MyTagPageState();
}

class _MyTagPageState extends State<MyTagPage> {
  List<TagItem> _tags = [
    TagItem(id: '1', label: 'Flutter', color: Colors.blue),
    TagItem(id: '2', label: 'Dart', color: Colors.orange),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TagChipSelector(
          items: _tags,
          onSelected: (item) {
            setState(() {
              final index = _tags.indexWhere((t) => t.id == item.id);
              _tags[index] = item;
            });
          },
        ),
      ),
    );
  }
}
```

## Available Parameters

| Parameter | Type | Description |
| :--- | :--- | :--- |
| `items` | `List<TagItem>` | The list of items to display as chips. |
| `onSelected` | `ValueChanged<TagItem>?` | Callback when a tag is selected/deselected. |
| `onDeleted` | `ValueChanged<TagItem>?` | Callback when the delete icon is tapped. |
| `multiSelect` | `bool` | Whether to show the selection checkmark (default: true). |
| `removable` | `bool` | Whether to show the delete icon (default: false). |
| `spacing` | `double` | Horizontal gap between chips. |
| `runSpacing` | `double` | Vertical gap between chip rows. |
| `labelStyle` | `TextStyle?` | Custom text style for the chip labels. |

## Package Structure

```
lib/
├── tag_chip_selector.dart
└── src/
    ├── tag_chip_selector_widget.dart
    └── tag_item.dart
```

## License

MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
