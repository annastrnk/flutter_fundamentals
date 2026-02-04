import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  void showMessage({
    required String message,
    VoidCallback? onUndo,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(this).clearSnackBars();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
         persist: false,
        action: onUndo != null
            ? SnackBarAction(
                label: 'Undo',
                onPressed: onUndo,
              )
            : null,
      ),
    );
  }
  }