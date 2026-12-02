import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

@singleton
class AppServices {
  File? profileImage;

  Future<String?> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );
    if (image == null) return null;
    final directory = await getApplicationDocumentsDirectory();
    final imagePath = path.join(
      directory.path,
      '${DateTime.now().millisecondsSinceEpoch}${path.extension(image.path)}',
    );
    profileImage = await File(image.path).copy(imagePath);
    return profileImage!.path;
  }
}
