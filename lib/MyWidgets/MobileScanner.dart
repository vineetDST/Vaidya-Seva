import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class MobileScanner extends StatefulWidget {
  final Function(String, dynamic) onDetect;

  const MobileScanner(
      {Key? key, required this.onDetect, required bool allowDuplicates})
      : super(key: key);

  @override
  State<MobileScanner> createState() => _MobileScannerState();
}

class _MobileScannerState extends State<MobileScanner> {
  bool isScanned = false;

  @override
  Widget build(BuildContext? context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR")),
      body: MobileScanner(
        allowDuplicates: false,
        onDetect: (barcode, args) {
          if (!isScanned && barcode != null) {
            isScanned = true;
            final String code = barcode;
            widget.onDetect(code, args);
            Navigator.pop(context!);
          }
        },
      ),
    );
  }
}
