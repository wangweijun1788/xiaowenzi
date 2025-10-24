import 'dart:io';
import 'dart:typed_data';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';


Future<void> saveAssetImageToGallery(BuildContext context, String assetPath) async {
  // 1. 请求权限（兼容Android/iOS）
  bool granted = false;
  if (Platform.isAndroid) {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (androidInfo.version.sdkInt >= 33) {
      granted = await Permission.photos.request().isGranted;
    } else {
      granted = await Permission.storage.request().isGranted;
    }
  } else if (Platform.isIOS) {
    granted = await Permission.photos.request().isGranted;
  }

  if (!granted) {
    // print("❌ 没有相册访问权限");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("没有相册访问权限"),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
    return;
  }

  // 2. 读取 assets 图片
  ByteData byteData = await rootBundle.load(assetPath);
  Uint8List imageBytes = byteData.buffer.asUint8List();

  // 3. 保存到相册
  final result = await ImageGallerySaverPlus.saveImage(
    imageBytes,
    quality: 100,
    name: "asset_${DateTime.now().millisecondsSinceEpoch}",
  );
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("✅ 文件已成功保存"),
      duration: Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
    ),
  );
  // print("✅ 保存结果: $result");
}


Future<void> saveAssetImageToGalleryForAndroid15(String imagePath) async {
  // 请求权限
  if (await Permission.photos.request().isDenied) {
    print("用户拒绝了相册访问权限");
    return;
  }

  // 1. 加载 asset 图片
  final ByteData bytes = await rootBundle.load(imagePath);
  final Uint8List imageData = bytes.buffer.asUint8List();

  // 2. 保存到系统相册
  final result = await ImageGallerySaverPlus.saveImage(
    imageData,
    quality: 100,
    name: "asset_${DateTime.now().millisecondsSinceEpoch}",
  );

  print("保存结果: $result");
}


