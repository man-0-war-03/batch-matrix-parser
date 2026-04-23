import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'process_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Upload an image of your matrices"),
            Text("\nCapture all matrices in a single image, matrices are processed from left to right row by row"),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => _pickImage(context),
              child: const Text("Upload Image"),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _pickImage(BuildContext context) async {
  final result = await FilePicker.pickFiles(
    type: FileType.image,
    allowMultiple: false,
  );

  final path = result?.files.single.path;
  if (path == null || !context.mounted) return;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ProcessScreen(image: path),
    ),
  );
}