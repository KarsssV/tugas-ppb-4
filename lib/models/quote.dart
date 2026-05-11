class Quote {
  final int? id;
  final String bookTitle;
  final String quoteText;
  final String? page;
  final String? character;
  final String createdAt;

  Quote({
    this.id,
    required this.bookTitle,
    required this.quoteText,
    this.page,
    this.character,
    required this.createdAt,
  });

  // Konversi dari Map (dipakai saat baca dari database)
  factory Quote.fromMap(Map<String, dynamic> map) {
    return Quote(
      id: map['id'],
      bookTitle: map['book_title'],
      quoteText: map['quote_text'],
      page: map['page'],
      character: map['character'],
      createdAt: map['created_at'],
    );
  }

  // Konversi ke Map (dipakai saat simpan ke database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'book_title': bookTitle,
      'quote_text': quoteText,
      'page': page,
      'character': character,
      'created_at': createdAt,
    };
  }
}