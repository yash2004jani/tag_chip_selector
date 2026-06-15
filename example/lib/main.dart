import 'package:flutter/material.dart';
import 'package:tag_chip_selector/tag_chip_selector.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tag Chip Selector Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<TagItem> _multiTags = [
    TagItem(id: '1', label: 'Flutter', color: Colors.blue),
    TagItem(id: '2', label: 'Dart', color: Colors.orange),
    TagItem(id: '3', label: 'Widgets', color: Colors.green),
    TagItem(id: '4', label: 'Material', color: Colors.red),
    TagItem(id: '5', label: 'Dynamic', color: Colors.purple),
    TagItem(id: '6', label: 'Clean Code', color: Colors.teal),
    TagItem(id: '7', label: 'Testing', color: Colors.indigo),
  ];

  List<TagItem> _singleTags = [
    TagItem(id: '1', label: 'Flutter', color: Colors.blue),
    TagItem(id: '2', label: 'Dart', color: Colors.orange),
    TagItem(id: '3', label: 'Widgets', color: Colors.green),
    TagItem(id: '4', label: 'Material', color: Colors.red),
    TagItem(id: '5', label: 'Dynamic', color: Colors.purple),
    TagItem(id: '6', label: 'Clean Code', color: Colors.teal),
    TagItem(id: '7', label: 'Testing', color: Colors.indigo),
  ];

  Future<void> _addNewTag() async {
    final TextEditingController controller = TextEditingController();
    final String? title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Tag'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Enter tag title'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (title != null && title.trim().isNotEmpty) {
      setState(() {
        final newId = DateTime.now().toString();
        final newLabel = title.trim();
        final newColor = Colors.primaries[_multiTags.length % Colors.primaries.length];
        
        _multiTags.add(TagItem(id: newId, label: newLabel, color: newColor));
        _singleTags.add(TagItem(id: newId, label: newLabel, color: newColor));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tag Chip Selector Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Multi-select and Removable Chips',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TagChipSelector(
              items: _multiTags,
              removable: true,
              onSelected: (item) {
                setState(() {
                  final index = _multiTags.indexWhere((t) => t.id == item.id);
                  if (index != -1) {
                    _multiTags[index] = item;
                  }
                });
              },
              onDeleted: (item) {
                setState(() {
                  _multiTags.removeWhere((t) => t.id == item.id);
                });
              },
            ),
            const Divider(height: 40),
            const Text(
              'Single Select (Logic handled by parent)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TagChipSelector(
              items: _singleTags,
              multiSelect: false,
              onSelected: (item) {
                setState(() {
                  for (int i = 0; i < _singleTags.length; i++) {
                    if (_singleTags[i].id == item.id) {
                      _singleTags[i] = item;
                    } else if (item.isSelected) {
                      _singleTags[i] = _singleTags[i].copyWith(isSelected: false);
                    }
                  }
                });
              },
            ),
            const Divider(height: 40),
            Text(
              'Multi Selected: ${_multiTags.where((t) => t.isSelected).map((t) => t.label).join(", ")}',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            Text(
              'Single Selected: ${_singleTags.where((t) => t.isSelected).map((t) => t.label).join(", ")}',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addNewTag,
              child: const Text('Add Tag'),
            ),
          ],
        ),
      ),
    );
  }
}
