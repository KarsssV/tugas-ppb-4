import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'dart:io';
import 'result_screen.dart';

class LoadingScreen extends StatefulWidget {
  final File imageFile;
  final VoidCallback onQuoteSaved;

  const LoadingScreen({
    super.key,
    required this.imageFile,
    required this.onQuoteSaved,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  String _statusText = 'Mempersiapkan gambar...';

  @override
  void initState() {
    super.initState();
    _processImage();
  }

  Future<void> _processImage() async {
    try {
      // Step 1
      setState(() => _statusText = 'Mempersiapkan gambar...');
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 2 - jalankan OCR
      setState(() => _statusText = 'Sedang membaca teks...');
      final inputImage = InputImage.fromFilePath(widget.imageFile.path); 
      final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
      final recognizedText = await textRecognizer.processImage(inputImage);
      await textRecognizer.close();

      // Step 3
      setState(() => _statusText = 'Hampir selesai...');
      await Future.delayed(const Duration(milliseconds: 300));

      final extractedText = recognizedText.text.trim();

      // Navigasi ke Result Screen
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              imageFile: widget.imageFile,
              extractedText: extractedText.isEmpty
                  ? 'Teks tidak terdeteksi. Coba foto ulang dengan pencahayaan lebih baik.'
                  : extractedText,
              onQuoteSaved: widget.onQuoteSaved,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _statusText = 'Terjadi kesalahan...');
        await Future.delayed(const Duration(seconds: 1));
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal membaca gambar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3D2C1E),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animasi loading
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Teks status
              const Text(
                '📖',
                style: TextStyle(fontSize: 48),
              ),
              const SizedBox(height: 16),
              const Text(
                'Membaca Kutipan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _statusText,
                  key: ValueKey(_statusText),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 48),

              // Preview gambar kecil
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  widget.imageFile,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Gambar yang sedang diproses',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}