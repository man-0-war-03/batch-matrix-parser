// Shared page shell and plain-text progress header.

import 'package:flutter/material.dart';

// High-level workflow steps used by the progress header.
enum ToolStep { upload, review, export }

// Centers content in a max-width card with title + step header.
class ToolPageShell extends StatelessWidget {
  final String title;
  final ToolStep currentStep;
  final Widget child;

  const ToolPageShell({
    super.key,
    required this.title,
    required this.currentStep,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _ProgressHeader(currentStep: currentStep),
                      const SizedBox(height: 24),
                      child,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  final ToolStep currentStep;

  const _ProgressHeader({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _stepText('Upload', ToolStep.upload),
        const Text('·', style: TextStyle(color: Colors.black38)),
        _stepText('Review', ToolStep.review),
        const Text('·', style: TextStyle(color: Colors.black38)),
        _stepText('Export', ToolStep.export),
      ],
    );
  }

  Widget _stepText(String label, ToolStep step) {
    // Highlight the active step; keep others muted.
    final isActive = currentStep == step;
    return Text(
      label,
      style: TextStyle(
        fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
        color: isActive ? Colors.black : Colors.black45,
      ),
    );
  }
}
