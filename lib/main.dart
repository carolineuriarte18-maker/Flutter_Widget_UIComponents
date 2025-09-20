import 'package:flutter/material.dart';

void main() {
  runApp(const OriginalSimpleDialogApp());
}

class OriginalSimpleDialogApp extends StatelessWidget {
  const OriginalSimpleDialogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const OriginalHomePage(),
    );
  }
}

class OriginalHomePage extends StatelessWidget {
  const OriginalHomePage({super.key});

  void _showSimpleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: const Text('GeeksforGeeks'),
          children: <Widget>[
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Option 1'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Option 2'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Original SimpleDialog")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showSimpleDialog(context),
          child: const Text("Show SimpleDialog"),
        ),
      ),
    );
  }
}
