import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../shared/navigation.dart';
import '../shared/widgets.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});
  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  bool _found = false;

  @override
  Widget build(BuildContext context) {
    final supported =
        kIsWeb ||
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    return PulseBackground(
      appBar: paBar('Scan room QR'),
      child: supported
          ? Column(
              children: [
                Expanded(
                  child: MobileScanner(
                    onDetect: (capture) {
                      if (_found) return;
                      for (final barcode in capture.barcodes) {
                        final code = barcode.rawValue?.trim() ?? '';
                        if (RegExp(r'^\d{4}$').hasMatch(code)) {
                          _found = true;
                          Navigator.of(context).pop(code);
                          return;
                        }
                      }
                    },
                    errorBuilder: (_, error) => Center(
                      child: Text(
                        'Camera unavailable. Return and enter the room code.\n${error.errorCode.name}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Point the camera at the host’s room QR code.'),
                ),
              ],
            )
          : const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Camera scanning is unavailable on this platform. Enter the room code instead.',
                ),
              ),
            ),
    );
  }
}
