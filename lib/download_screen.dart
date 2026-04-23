// Export step: simulate processing, then let the user save the bundled Excel file.
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home.dart';
import 'utils.dart';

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
    // Simulated processing delay to match the current flow.
    loading = Future.delayed(const Duration(seconds: 10));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: loading,
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.done) {
          return ToolPageShell(
            title: 'Export complete',
            currentStep: ToolStep.export,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton(
                  onPressed: () => _downloadFile(context),
                  child: const Text('Download Excel File'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _goToHome(context),
                  child: const Text('Back to Home'),
                ),
              ],
            ),
          );
        }

        return const ToolPageShell(
          title: 'Export',
          currentStep: ToolStep.export,
          child: Row(
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
              SizedBox(width: 12),
              Text('Preparing export...'),
            ],
          ),
        );
      },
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

  // Load the bundled template export from assets.
  final data = await rootBundle.load('assets/matrices.xlsx');
  final bytes = data.buffer.asUint8List();

  // Ensure the saved filename ends with .xlsx.
  final finalPath = savePath.toLowerCase().endsWith('.xlsx')
      ? savePath
      : '$savePath.xlsx';

  final file = File(finalPath);
  await file.writeAsBytes(bytes, flush: true);

  _goToHome(context);
}

void _goToHome(BuildContext context) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const HomeScreen(),
    ),
  );
}
