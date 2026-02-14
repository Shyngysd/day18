import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  bool isDark = false;

  final ThemeData lightTheme = ThemeData.light().copyWith(
    colorScheme: const ColorScheme.light(primary: Colors.blue),
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
  );

  final ThemeData darkTheme = ThemeData.dark().copyWith(
    colorScheme: const ColorScheme.dark(primary: Colors.teal),
    primaryColor: Colors.teal,
    scaffoldBackgroundColor: Colors.black,
  );

  void _toggleTheme() => setState(() => isDark = !isDark);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adaptive Theme Demo',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(isDark: isDark, onToggle: _toggleTheme),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggle;

  const HomePage({Key? key, required this.isDark, required this.onToggle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool wide = width > 600;
    final double padding = wide ? 32.0 : 12.0;
    final double fontSize = wide ? 20.0 : 16.0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Adaptive Theme Demo', style: TextStyle(fontSize: fontSize + 2)),
        actions: [
          Row(
            children: [
              Icon(isDark ? Icons.nightlight_round : Icons.wb_sunny),
              Switch(value: isDark, onChanged: (_) => onToggle()),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(padding),
        child: wide
            ? Row(
                children: [
                  Expanded(child: _buildCard(context, fontSize, 'Left column', 'Some content here')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildCard(context, fontSize, 'Right column', 'More content here')),
                ],
              )
            : Column(
                children: [
                  _buildCard(context, fontSize, 'Top item', 'Some content here'),
                  const SizedBox(height: 12),
                  _buildCard(context, fontSize, 'Bottom item', 'More content here'),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onToggle,
        child: Icon(isDark ? Icons.wb_sunny : Icons.nightlight_round),
      ),
    );
  }

  Widget _buildCard(BuildContext context, double fontSize, String title, String body) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: fontSize + 2, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(body, style: TextStyle(fontSize: fontSize)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: List.generate(4, (i) => Chip(label: Text('Tag ${i + 1}'))),
            ),
          ],
        ),
      ),
    );
  }
}
