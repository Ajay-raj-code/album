import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

Future<Uint8List?> getVideoThumbnail(String path) async {
  final uint8list = await VideoThumbnail.thumbnailData(
    video: path,             // local path of the video
    imageFormat: ImageFormat.JPEG,
    maxHeight: 300,
    timeMs: 5000,// specify the size
    quality: 75,
  );
  return uint8list;
}
Widget buildVideoThumbnail(AssetEntity video) {
  return FutureBuilder<Uint8List?>(
    future: video.file.then((f) => getVideoThumbnail(f!.path)),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.hasData && snapshot.data != null) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.memory(snapshot.data!, fit: BoxFit.cover),
            const Center(
              child: Icon(Icons.play_circle_fill, size: 40, color: Colors.white70),
            ),
          ],
        );
      }
      return const Icon(Icons.broken_image);
    },
  );
}