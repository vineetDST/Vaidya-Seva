import 'package:flutter/material.dart';

class ProgressDialog {
  final BuildContext context;
  final bool barrierDismissible;
  bool _isShowing = false;

  ProgressDialog({
    required this.context,
    this.barrierDismissible = false,
  });

  void showMaterial({
    String title = "Loading",
    String message = "Please wait",
  }) {
    if (_isShowing) return;
    _isShowing = true;

    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      useRootNavigator: true,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 20),
              Expanded(child: Text(message)),
            ],
          ),
        );
      },
    );
  }

  // void dismiss() {
  //   print(" in dismiss() isShowing: $_isShowing");
  //   // if (_isShowing) {
  //   Navigator.of(context, rootNavigator: true).pop();
  //   _isShowing = false;
  //   // }
  // }

  void dismiss() {
    if (Navigator.canPop(context)) {
      Navigator.of(context, rootNavigator: true).pop();
    }
    _isShowing = false;
  }
}
