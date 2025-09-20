import 'package:flutter/material.dart';

void main() {
  runApp(const ModifiedSimpleDialogApp());
}

class ModifiedSimpleDialogApp extends StatelessWidget {
  const ModifiedSimpleDialogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ModifiedHomePage(),
    );
  }
}

class ModifiedHomePage extends StatelessWidget {
  const ModifiedHomePage({super.key});

  void _showModifiedSimpleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          // Modified: Added rounded corners and light background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          backgroundColor: Colors.grey[100],
          // Modified: Replaced plain title with row + X button
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Shopping'),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.red),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          children: <Widget>[
            // Modified: Added icon beside text (Option 1)
            SimpleDialogOption(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("You selected Option 1")),
                );
                Navigator.pop(context);
              },
              child: Row(
                children: const [
                  Icon(Icons.shopping_cart, color: Colors.blue), //Added icon
                  SizedBox(width: 8),
                  Text('Option 1'),
                ],
              ),
            ),
            const Divider(),  //Modified: Added divider between options
            //Modified: Added icon beside text (Option 2)
            SimpleDialogOption(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("You selected Option 2")),
                );
                Navigator.pop(context);
              },
              child: Row(
                children: const [
                  Icon(Icons.payment, color: Colors.green),//Added icon
                  SizedBox(width: 8),
                  Text('Option 2'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Modified SimpleDialog")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showModifiedSimpleDialog(context),
          child: const Text("Show Modified SimpleDialog"),
        ),
      ),
    );
  }
}

// Modifications made and reasons:

//Rounded corners
//Makes the dialog look modern and clean instead of plain white with sharp edges.

//Title with X button
//Users can now dismiss the dialog faster without choosing an option.

//Icons beside options
//Visual cues help users quickly identify the purpose of each option.

//Dividers between options
//Improves readability and separates options clearly.
