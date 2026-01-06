import 'dart:io';

class UploadService {
  static Future<String> subirImagen(File imagen) async {
    await Future.delayed(const Duration(seconds: 2));
    return 'Imagen subida correctamente';
  }
}
