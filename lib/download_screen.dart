import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DownloadScreen extends StatefulWidget {
  const DownloadScreen({super.key});

  @override
  State<DownloadScreen> createState() => _DownloadScreenState();
}

class _DownloadScreenState extends State<DownloadScreen> {
  late final Future<void> loading;

  @override
  void initState() {
    super.initState();
    loading = Future.delayed(const Duration(seconds: 10));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<void>(
        future: loading,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.done) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Your file is ready."),
                  SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () => _downloadFile(context),
                    child: const Text("Download"),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => _backToHome(context),
                    child: const Text("Back to Home"),
                  ),
                ],
              ),
            );
          }

          else {
            // loading screen
            return const Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          }
        },
      ),
    );
  }
}

Future<void> _downloadFile(BuildContext context) async {
  final savePath = await FilePicker.saveFile(
    dialogTitle: 'Save matrices.xlsx',
    fileName: 'matrices.xlsx',
    type: FileType.custom,
    allowedExtensions: ['xlsx'],
  );

  if (savePath == null) return;

  final data = await rootBundle.load('assets/matrices.xlsx');
  final bytes = data.buffer.asUint8List();

  final finalPath = savePath.toLowerCase().endsWith('.xlsx')
      ? savePath
      : '$savePath.xlsx';

  final file = File(finalPath);
  await file.writeAsBytes(bytes, flush: true);

  Navigator.pop(context);
  Navigator.pop(context);
}

void _backToHome(BuildContext context) {
  Navigator.pop(context);
  Navigator.pop(context);
}