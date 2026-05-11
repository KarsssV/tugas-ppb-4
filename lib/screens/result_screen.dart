import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import '../db/database_helper.dart';
import '../models/quote.dart';

class ResultScreen extends StatefulWidget {
  final File imageFile;
  final String extractedText;
  final VoidCallback onQuoteSaved;

  const ResultScreen({
    super.key,
    required this.imageFile,
    required this.extractedText,
    required this.onQuoteSaved,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late TextEditingController _quoteController;
  late TextEditingController _titleController;
  late TextEditingController _pageController;
  late TextEditingController _characterController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _quoteController = TextEditingController(text: widget.extractedText);
    _titleController = TextEditingController();
    _pageController = TextEditingController();
    _characterController = TextEditingController();
  }

  @override
  void dispose() {
    _quoteController.dispose();
    _titleController.dispose();
    _pageController.dispose();
    _characterController.dispose();
    super.dispose();
  }

  Future<void> _saveQuote() async {
    // Validasi judul & kutipan wajib diisi
    if (_titleController.text.trim().isEmpty) {
      _showSnackbar('Judul buku tidak boleh kosong!', isError: true);
      return;
    }
    if (_quoteController.text.trim().isEmpty) {
      _showSnackbar('Teks kutipan tidak boleh kosong!', isError: true);
      return;
    }

    setState(() => _isSaving = true);

    final quote = Quote(
      bookTitle: _titleController.text.trim(),
      quoteText: _quoteController.text.trim(),
      page: _pageController.text.trim().isEmpty ? null : _pageController.text.trim(),
      character: _characterController.text.trim().isEmpty ? null : _characterController.text.trim(),
      createdAt: DateTime.now().toIso8601String(),
    );

    await DatabaseHelper.instance.insertQuote(quote);

    setState(() => _isSaving = false);

    widget.onQuoteSaved(); // refresh list di Home Screen

    if (mounted) {
      _showSnackbar('Kutipan berhasil disimpan! 🎉');
      await Future.delayed(const Duration(milliseconds: 800));
      Navigator.pop(context); // balik ke Home
    }
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _quoteController.text));
    _showSnackbar('Kutipan disalin ke clipboard! 📋');
  }

  void _showSnackbar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : const Color(0xFF3D2C1E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3D2C1E),
        title: const Text(
          'Hasil Scan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          // Tombol copy di AppBar
          IconButton(
            onPressed: _copyToClipboard,
            icon: const Icon(Icons.copy, color: Colors.white),
            tooltip: 'Salin kutipan',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview gambar
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                widget.imageFile,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // ── Field Judul Buku ──
            _buildLabel('📚 Judul Buku', isRequired: true),
            const SizedBox(height: 6),
            _buildTextField(
              controller: _titleController,
              hint: 'Contoh: Laskar Pelangi',
              icon: Icons.book_outlined,
            ),
            const SizedBox(height: 16),

            // ── Field Halaman & Karakter (sejajar) ──
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('📄 Halaman', isRequired: false),
                      const SizedBox(height: 6),
                      _buildTextField(
                        controller: _pageController,
                        hint: 'Contoh: 42',
                        icon: Icons.menu_book_outlined,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('🗣️ Karakter', isRequired: false),
                      const SizedBox(height: 6),
                      _buildTextField(
                        controller: _characterController,
                        hint: 'Contoh: Ikal',
                        icon: Icons.person_outline,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ── Field Teks Kutipan ──
            Row(
              children: [
                _buildLabel('✏️ Teks Kutipan', isRequired: true),
                const Spacer(),
                Text(
                  'Bisa diedit langsung',
                  style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: _quoteController,
                maxLines: 8,
                style: const TextStyle(fontSize: 14, height: 1.5),
                decoration: const InputDecoration(
                  hintText: 'Teks hasil scan akan muncul di sini...',
                  contentPadding: EdgeInsets.all(14),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 28),

            // ── Tombol Simpan ──
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveQuote,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3D2C1E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(
                  _isSaving ? 'Menyimpan...' : 'Simpan Kutipan',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // ── Tombol Copy (alternatif) ──
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _copyToClipboard,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF3D2C1E),
                  side: const BorderSide(color: Color(0xFF3D2C1E)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.copy_outlined),
                label: const Text(
                  'Salin ke Clipboard',
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text, {required bool isRequired}) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF3D2C1E),
          ),
        ),
        if (isRequired) ...[
          const SizedBox(width: 4),
          const Text('*', style: TextStyle(color: Colors.red, fontSize: 14)),
        ] else ...[
          const SizedBox(width: 4),
          Text('(opsional)',
              style: TextStyle(fontSize: 11, color: Colors.grey[500])),
        ],
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
          prefixIcon: Icon(icon, size: 20, color: const Color(0xFF3D2C1E)),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          border: InputBorder.none,
        ),
      ),
    );
  }
}