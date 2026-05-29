import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'dart:io';

class AddPostForm extends ConsumerStatefulWidget {
  const AddPostForm({super.key});

  @override
  ConsumerState<AddPostForm> createState() => _AddPostFormState();
}

class _AddPostFormState extends ConsumerState<AddPostForm> {
  final ImagePicker _picker = ImagePicker();
  File? _file;
  String? _mediaType;
  VideoPlayerController? _videoPlayerController;

  Future<void> _pickMedia(ImageSource source, String type) async {
    final XFile? pickedFile = type == 'video'
        ? await _picker.pickVideo(source: source)
        : await _picker.pickImage(source: source);

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      if (type == 'video') {
        final controller = VideoPlayerController.file(file);
        await controller.initialize();
        if (controller.value.duration.inSeconds > 30) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("El video debe ser menor a 30 segundos")),
            );
          }
          await controller.dispose();
          return;
        }
        setState(() {
          _file = file;
          _mediaType = 'video';
          _videoPlayerController = controller;
        });
      } else {
        setState(() {
          _file = file;
          _mediaType = 'photo';
        });
      }
    }
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Nuevo Post"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(decoration: const InputDecoration(labelText: "Pie de Foto")),
          const SizedBox(height: 10),
          if (_file == null) ...[
            OutlinedButton(onPressed: () => _pickMedia(ImageSource.gallery, 'photo'), child: const Text("Seleccionar Imagen")),
            OutlinedButton(onPressed: () => _pickMedia(ImageSource.gallery, 'video'), child: const Text("Seleccionar Video")),
          ] else ...[
            _mediaType == 'photo'
                ? Image.file(_file!, height: 100)
                : AspectRatio(aspectRatio: _videoPlayerController!.value.aspectRatio, child: VideoPlayer(_videoPlayerController!)),
            TextButton(onPressed: () => setState(() => _file = null), child: const Text("Eliminar"))
          ]
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(onPressed: () {}, child: const Text("Publicar")),
      ],
    );
  }
}
