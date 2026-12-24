import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../shared/theme.dart';

class RoomQrCard extends StatelessWidget {
  final String roomId;
  final double size;
  const RoomQrCard({super.key, required this.roomId, this.size = 176});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Semantics(
        label: 'Room QR code for $roomId',
        child: QrImageView(
          data: roomId,
          version: QrVersions.auto,
          size: size,
          backgroundColor: Colors.white,
          padding: const EdgeInsets.all(12),
          errorCorrectionLevel: QrErrorCorrectLevel.M,
        ),
      ),
      const SizedBox(height: 8),
      SelectableText(
        roomId,
        style: const TextStyle(
          color: PA.neon,
          fontSize: 30,
          fontWeight: FontWeight.bold,
          letterSpacing: 5,
        ),
      ),
      const Text(
        'Scan or enter this room code',
        style: TextStyle(color: PA.muted),
      ),
    ],
  );
}
