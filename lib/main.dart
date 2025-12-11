import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const NativeLabApp());
}

class NativeLabApp extends StatelessWidget {
  const NativeLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Native Lab',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NativePage(),
    );
  }
}

class NativePage extends StatefulWidget {
  const NativePage({super.key});

  @override
  State<NativePage> createState() => _NativePageState();
}

class _NativePageState extends State<NativePage> {
  static const platform = MethodChannel('native/time_channel');

  String currentTime = "—";
  File? capturedImage;

  Future<void> getNativeTime() async {
    try {
      final String result = await platform.invokeMethod('getCurrentTime');
      setState(() => currentTime = result);
    } catch (e) {
      setState(() => currentTime = "Error: $e");
    }
  }

  Future<void> takePhoto() async {
    final ImagePicker picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      setState(() {
        capturedImage = File(photo.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Native Platform Features")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: getNativeTime,
              child: const Text("Отримати час з нативного коду"),
            ),
            const SizedBox(height: 10),
            Text(
              "Поточний час: $currentTime",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: takePhoto,
              child: const Text("Зробити фото"),
            ),
            const SizedBox(height: 20),

            capturedImage != null
                ? Image.file(capturedImage!, height: 250)
                : const Text("Фото ще не зроблено"),
          ],
        ),
      ),
    );
  }
}
