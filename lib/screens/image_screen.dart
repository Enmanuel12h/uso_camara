import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/upload_service.dart';

class ImageScreen extends StatefulWidget {
  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  File? imagen;
  final ImagePicker picker = ImagePicker();

  Future<void> tomarFoto() async {
    final XFile? foto =
        await picker.pickImage(source: ImageSource.camera);

    if (foto != null) {
      setState(() {
        imagen = File(foto.path);
      });
    }
  }

  Future<void> seleccionarGaleria() async {
    final XFile? archivo =
        await picker.pickImage(source: ImageSource.gallery);

    if (archivo != null) {
      setState(() {
        imagen = File(archivo.path);
      });
    }
  }

  Future<void> subirImagen() async {
    if (imagen == null) return;

    final respuesta = await UploadService.subirImagen(imagen!);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(respuesta)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manejo de Imágenes')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            imagen != null
                ? Image.file(imagen!, height: 200)
                : const Text('No hay imagen seleccionada'),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: tomarFoto,
              icon: const Icon(Icons.camera),
              label: const Text('Tomar Foto'),
            ),
            ElevatedButton.icon(
              onPressed: seleccionarGaleria,
              icon: const Icon(Icons.image),
              label: const Text('Galería'),
            ),
            ElevatedButton.icon(
              onPressed: subirImagen,
              icon: const Icon(Icons.cloud_upload),
              label: const Text('Subir Imagen'),
            ),
          ],
        ),
      ),
    );
  }
}
