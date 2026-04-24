// Upload step: pick an image and move to review.

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'process_screen.dart';
import 'utils.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Upload page content; file picking logic is below.
    return ToolPageShell(
      title: 'Import worksheet image',
      currentStep: ToolStep.upload,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Upload one image containing all matrices.'),
          const SizedBox(height: 8),
          const Text(
            'Matrices will be processed from left to right, row by row.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => _pickImage(context),
            child: const Text('Upload Image'),
          ),
        ],
      ),
    );
  }
}

// Pick one image and navigate to the review step with its path.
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
