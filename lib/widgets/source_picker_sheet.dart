import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../screens/loading_screen.dart';

class SourcePickerSheet extends StatelessWidget {
  final VoidCallback onQuoteSaved;

  const SourcePickerSheet({super.key, required this.onQuoteSaved});

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      imageQuality: 70,   
      maxWidth: 1280,     
      maxHeight: 1280, 
    );

    if (picked == null) return; // User batal pilih gambar

    final imageFile = File(picked.path);

    // Pastikan context masih ada (belum kena dispose)
    if (context.mounted) {
      // 1. Tutup bottom sheet
      Navigator.pop(context);

      // 2. Pindah ke loading screen, bawa file gambarnya
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LoadingScreen(
            imageFile: imageFile,
            onQuoteSaved: onQuoteSaved,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar di atas
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Pilih Sumber Gambar',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3D2C1E),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Foto halaman buku yang ingin kamu simpan kutipannya',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Tombol Kamera
          _PickerOption(
            icon: Icons.camera_alt_outlined,
            title: 'Ambil dari Kamera',
            subtitle: 'Foto langsung halaman bukumu',
            onTap: () => _pickImage(context, ImageSource.camera),
          ),
          const SizedBox(height: 12),

          // Tombol Galeri
          _PickerOption(
            icon: Icons.photo_library_outlined,
            title: 'Pilih dari Galeri',
            subtitle: 'Gunakan foto yang sudah ada',
            onTap: () => _pickImage(context, ImageSource.gallery),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// Widget tombol pilihan — dipisah biar rapi
class _PickerOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _PickerOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF3D2C1E).withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF3D2C1E).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFF3D2C1E), size: 24),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 15)),
                Text(subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}