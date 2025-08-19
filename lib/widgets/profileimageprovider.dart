import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ProfileImageProvider with ChangeNotifier {
  File? _imageFile;
  late Box _mydb;

  File? get imageFile => _imageFile;

  ProfileImageProvider() {
    _init();
  }

  void _init() {
    _mydb = Hive.box('mydb');
    String? savedPath = _mydb.get('profile_image_path');
    if (savedPath != null && File(savedPath).existsSync()) {
      _imageFile = File(savedPath);
      notifyListeners();
    }
  }

  Future<void> setImage(File image) async {
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = path.basename(image.path);
    final savedImage = await image.copy('${appDir.path}/$fileName');

    _imageFile = savedImage;
    await _mydb.put('profile_image_path', savedImage.path);

    notifyListeners();
  }

  Future<void> clearImage() async {
    if (_imageFile != null) {
      try {
        if (_imageFile!.existsSync()) {
          _imageFile!.deleteSync();
        }
      } catch (e) {
        // Handle error if needed
      }
    }

    _imageFile = null;
    await _mydb.delete('profile_image_path');
    notifyListeners();
  }
}