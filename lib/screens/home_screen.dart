import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/quote.dart';
import '../widgets/source_picker_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Quote> _quotes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuotes();
  }

  // Ambil semua quote dari database
  Future<void> _loadQuotes() async {
    setState(() => _isLoading = true);
    final quotes = await DatabaseHelper.instance.getAllQuotes();
    setState(() {
      _quotes = quotes;
      _isLoading = false;
    });
  }

  // Hapus quote dengan konfirmasi dulu
  Future<void> _deleteQuote(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Kutipan?'),
        content: const Text('Kutipan ini akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await DatabaseHelper.instance.deleteQuote(id);
      _loadQuotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3D2C1E),
        title: const Text(
          '📚 Kutipan Bukuku',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _quotes.isEmpty
              ? _buildEmptyState()
              : _buildQuoteList(),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF3D2C1E),
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) => SourcePickerSheet(onQuoteSaved: _loadQuotes),
          );
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Scan Buku', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  // Tampilan kalau belum ada data
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('📖', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 16),
          const Text(
            'Belum ada kutipan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3D2C1E),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Yuk scan buku pertamamu!',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  // Tampilan list quote
  Widget _buildQuoteList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _quotes.length,
      itemBuilder: (context, index) {
        final quote = _quotes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Judul Buku
                Row(
                  children: [
                    const Icon(Icons.book, size: 16, color: Color(0xFF3D2C1E)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        quote.bookTitle,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color(0xFF3D2C1E),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Tombol hapus
                    GestureDetector(
                      onTap: () => _deleteQuote(quote.id!),
                      child: const Icon(Icons.delete_outline,
                          size: 20, color: Colors.grey),
                    ),
                  ],
                ),
                const Divider(height: 12),
                // Isi kutipan
                Text(
                  '"${quote.quoteText}"',
                  style: const TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                // Info halaman & karakter (kalau ada)
                if (quote.character != null || quote.page != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (quote.character != null)
                        _infoChip(Icons.person_outline, quote.character!),
                      if (quote.page != null) ...[
                        const SizedBox(width: 8),
                        _infoChip(Icons.menu_book_outlined, 'Hal. ${quote.page}'),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 13, color: Colors.grey[600]),
        const SizedBox(width: 3),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }
}