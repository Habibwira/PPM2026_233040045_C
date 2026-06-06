import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  final String name;

  const CategoryPage({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    Widget body;

    switch (name) {
      case 'Display':
        body = const DisplayDemo();
        break;

      case 'Input':
        body = const InputDemo();
        break;

      case 'Button':
        body = const ButtonDemo();
        break;

      case 'Feedback':
        body = const FeedbackDemo();
        break;

      case 'Layout':
        body = const LayoutDemo();
        break;

      default:
        body = const Center(
          child: Text('?'),
        );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: body,
      ),
    );
  }
}

// =====================================================
// DISPLAY DEMO
// =====================================================

class DisplayDemo extends StatelessWidget {
  const DisplayDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const Text(
          'Card',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        const Card(
          child: ListTile(
            leading: Icon(Icons.album),
            title: Text('Judul Item'),
            subtitle: Text('Subjudul'),
          ),
        ),

        const SizedBox(height: 16),

        const Text(
          'Chip',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        const Wrap(
          spacing: 8,

          children: [
            Chip(label: Text('Flutter')),
            Chip(label: Text('Dart')),
            Chip(label: Text('Mobile')),
          ],
        ),

        const SizedBox(height: 16),

        const Divider(thickness: 2),

        const SizedBox(height: 16),

        Row(
          children: const [
            CircleAvatar(
              child: Text('A'),
            ),

            SizedBox(width: 12),

            CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.check),
            ),

            SizedBox(width: 12),

            Icon(
              Icons.star,
              color: Colors.amber,
              size: 40,
            ),
          ],
        ),
      ],
    );
  }
}

// =====================================================
// INPUT DEMO
// =====================================================

class InputDemo extends StatefulWidget {
  const InputDemo({super.key});

  @override
  State<InputDemo> createState() =>
      _InputDemoState();
}

class _InputDemoState
    extends State<InputDemo> {
  bool checked = false;

  bool switched = true;

  double slider = 0.5;

  String? dropdown = 'Apel';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const TextField(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Nama',
          ),
        ),

        const SizedBox(height: 16),

        CheckboxListTile(
          title: const Text('Checkbox'),

          value: checked,

          onChanged: (v) {
            setState(() {
              checked = v ?? false;
            });
          },
        ),

        SwitchListTile(
          title: const Text('Switch'),

          value: switched,

          onChanged: (v) {
            setState(() {
              switched = v;
            });
          },
        ),

        Slider(
          value: slider,

          onChanged: (v) {
            setState(() {
              slider = v;
            });
          },
        ),

        DropdownButton<String>(
          value: dropdown,

          items: [
            'Apel',
            'Jeruk',
            'Mangga',
          ]
              .map(
                (e) => DropdownMenuItem(
              value: e,
              child: Text(e),
            ),
          )
              .toList(),

          onChanged: (v) {
            setState(() {
              dropdown = v;
            });
          },
        ),
      ],
    );
  }
}

// =====================================================
// BUTTON DEMO
// =====================================================

class ButtonDemo extends StatelessWidget {
  const ButtonDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        ElevatedButton(
          onPressed: () {},
          child: const Text('Elevated'),
        ),

        const SizedBox(height: 8),

        FilledButton(
          onPressed: () {},
          child: const Text('Filled'),
        ),

        const SizedBox(height: 8),

        OutlinedButton(
          onPressed: () {},
          child: const Text('Outlined'),
        ),

        const SizedBox(height: 8),

        TextButton(
          onPressed: () {},
          child: const Text('Text Button'),
        ),
      ],
    );
  }
}

// =====================================================
// FEEDBACK DEMO
// =====================================================

class FeedbackDemo extends StatelessWidget {
  const FeedbackDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.stretch,

      children: [
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content:
                Text('Halo dari SnackBar!'),
              ),
            );
          },

          child:
          const Text('Tampilkan SnackBar'),
        ),

        const SizedBox(height: 8),

        ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,

              builder: (_) => AlertDialog(
                title:
                const Text('Konfirmasi'),

                content: const Text(
                  'Yakin ingin lanjut?',
                ),

                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: const Text('Batal'),
                  ),
                ],
              ),
            );
          },

          child:
          const Text('Tampilkan Dialog'),
        ),

        const SizedBox(height: 16),

        const LinearProgressIndicator(
          value: 0.6,
        ),

        const SizedBox(height: 20),

        const Center(
          child:
          CircularProgressIndicator(),
        ),
      ],
    );
  }
}

// =====================================================
// LAYOUT DEMO
// =====================================================

class LayoutDemo extends StatelessWidget {
  const LayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const Text(
          'Wrap Widget',
        ),

        const SizedBox(height: 8),

        Wrap(
          spacing: 8,
          runSpacing: 8,

          children: List.generate(
            8,
                (i) => Container(
              padding:
              const EdgeInsets.all(12),

              color: Colors.teal.shade100,

              child: Text(
                'Item ${i + 1}',
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 200,

          child: GridView.count(
            crossAxisCount: 3,

            mainAxisSpacing: 8,

            crossAxisSpacing: 8,

            children: List.generate(
              6,
                  (i) => Container(
                alignment: Alignment.center,

                color:
                Colors.purple.shade100,

                child: Text(
                  '${i + 1}',
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
