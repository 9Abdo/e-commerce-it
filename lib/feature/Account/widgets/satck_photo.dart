import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/constimage.dart';



class SatckPhoto extends StatelessWidget {
  const SatckPhoto({super.key, required this.onTap, required this.image});
  final void Function()? onTap;
  final File? image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 65,
          backgroundImage: image != null
              ? FileImage(image!)
              : AssetImage(Constimage.avaterImage) as ImageProvider,
        ),

        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: Icon(Icons.camera_alt, size: 20, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
