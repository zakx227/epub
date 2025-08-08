import 'dart:io';
import 'package:epub/chapter_drawer.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_epub_viewer/flutter_epub_viewer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Epub Reader',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final EpubController epubController = EpubController();
  String? filePath;

  Future<void> pickAndOpenEpub() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['epub'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        filePath = result.files.single.path;
      });
      if (!mounted) return;
      if (result.files.single.path == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Aucun fichier EPUB sélectionné.")),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Scaffold(
            endDrawer: ChapterDrawer(controller: epubController),
            appBar: AppBar(title: Text("Lecture EPUB")),
            body: SafeArea(
              child: EpubViewer(
                epubSource: EpubSource.fromFile(File(filePath!)),
                epubController: epubController,
              ),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Epub Reader',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 100),
            Text(
              'Welcome to the Epub Reader!',
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            SizedBox(height: 100),
            SizedBox(
              height: 50,
              width: 300,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: pickAndOpenEpub,
                child: const Text(
                  'Open Epub File',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
