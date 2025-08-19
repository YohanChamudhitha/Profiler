import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:profiler/widgets/profileimageprovider.dart';
import 'package:provider/provider.dart';


class ProfileImgWidget extends StatefulWidget {
  const ProfileImgWidget({super.key});

  @override
  State<ProfileImgWidget> createState() => _ProfileImgWidgetState();
}

class _ProfileImgWidgetState extends State<ProfileImgWidget> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _showPickOptionsDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey.withOpacity(0.5),
        title: const Text("Choose Profile Picture"),
        content: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaY: 10, sigmaX: 10),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.photo_camera),
                    title: const Text("Take photo"),
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.camera);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: const Text("Pick from gallery"),
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.gallery);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.cancel),
                    title: const Text("Cancel"),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      final imageFile = File(pickedFile.path);
      // Update provider
      Provider.of<ProfileImageProvider>(context, listen: false)
          .setImage(imageFile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileImage = Provider.of<ProfileImageProvider>(context).imageFile;
    final imageSize = MediaQuery.of(context).size.width * 0.25;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        GestureDetector(
          onTap: () => _showPickOptionsDialog(context),
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                width: imageSize,
                height: imageSize,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: profileImage == null
                    ? const Icon(Icons.person, size: 80)
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    profileImage,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -10,
          left: imageSize * 0.8,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.08,
            height: MediaQuery.of(context).size.width * 0.08,
            decoration: BoxDecoration(
              color: Colors.purpleAccent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.edit, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }
}
