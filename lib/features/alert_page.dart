import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../features/feed_repository.dart';
import '../models/sanitary_alert.dart';

class AlertPage extends StatefulWidget {
  const AlertPage({super.key});

  @override
  State<AlertPage> createState() => _AlertPageState();
}

class _AlertPageState extends State<AlertPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _imagePath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _imagePath = image.path;
      });
    }
  }

  void _publishAlert () async {
    if (_titleController.text.isEmpty ||
        _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos')),
      );
      return;
    }

    await FeedRepository.addAlert(
     SanitaryAlert(
      title: _titleController.text,
      description: _descriptionController.text,
      region: 'Minas Gerais',
      issuer: 'Órgão de Defesa Sanitária',
      createdAt: DateTime.now(),
      imagePath: _imagePath,
     ),
    );



    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Alerta Sanitário'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título do alerta',
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Descrição do alerta',
              ),
            ),
            const SizedBox(height: 16),

            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: const Text('Adicionar imagem'),
            ),

            if (_imagePath != null) ...[
              const SizedBox(height: 12),
              Image.file(
                File(_imagePath!),
                height: 200,
                fit: BoxFit.cover,
              ),
            ],

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _publishAlert,
              child: const Text('Publicar Alerta'),
            ),
          ],
        ),
      ),
    );
  }
}
