import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ReceiptStorageService {
  const ReceiptStorageService();

  Future<String> compressAndStore(String sourcePath) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final receiptsDir = Directory(p.join(appDocDir.path, 'receipts'));
    await receiptsDir.create(recursive: true);

    final filename = 'rcp_${DateTime.now().millisecondsSinceEpoch}.webp';
    final outputPath = p.join(receiptsDir.path, filename);
    final compressed = await FlutterImageCompress.compressAndGetFile(
      sourcePath,
      outputPath,
      minWidth: 800,
      minHeight: 800,
      quality: 60,
      format: CompressFormat.webp,
    );
    if (compressed == null) {
      throw StateError('Gagal mengompres gambar bukti.');
    }

    return p.join('receipts', filename);
  }

  Future<File> resolve(String relativePath) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final resolved = p.normalize(p.join(appDocDir.path, relativePath));
    if (!p.isWithin(appDocDir.path, resolved)) {
      throw ArgumentError.value(relativePath, 'relativePath', 'Invalid path.');
    }
    return File(resolved);
  }
}
