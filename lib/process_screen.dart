import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'download_screen.dart';

class ProcessScreen extends StatelessWidget {
  final String image;

  const ProcessScreen({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final imageName = image.split(RegExp(r'[\\/]')).last;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("$imageName is ready for processing"),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DownloadScreen(),
                ),
              ),
              child: Text("Process Image"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _pickAnotherImage(context),
              child: Text("Replace Image"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            )
          ],
        ),
      ),
    );
  }
}

Future<void> _pickAnotherImage(BuildContext context) async {
  final result = await FilePicker.pickFiles(
    type: FileType.image,
    allowMultiple: false,
  );

  final path = result?.files.single.path;
  if (path == null || !context.mounted) return;

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => ProcessScreen(image: path),
    ),
  );
}