import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../features/feed_repository.dart';
import '../models/research_post.dart';

class ResearchPage extends StatefulWidget {
  const ResearchPage({super.key});

  @override
  State<ResearchPage> createState() => _ResearchPageState();
}

class _ResearchPageState extends State<ResearchPage> {
  final _titleController = TextEditingController();
  final _summaryController = TextEditingController();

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

  Future<void> _publishResearch() async {
    if (_titleController.text.isEmpty ||
        _summaryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos')),
      );
      return;
    }

    await FeedRepository.addResearch(
      ResearchPost(
        title: _titleController.text,
        summary: _summaryController.text,
        author: 'Acadêmico',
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
        title: const Text('Nova Pesquisa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Título da pesquisa',
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _summaryController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Resumo da pesquisa',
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
              onPressed: _publishResearch,
              child: const Text('Publicar'),
            ),
          ],
        ),
      ),
    );
  }
}

