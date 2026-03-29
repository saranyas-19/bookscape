import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import '../widgets/book_card.dart';
import 'book_detail_screen.dart';

class BookSearchDelegate extends SearchDelegate<Book?> {
  List<Book> _allBooks = [];
  bool _isLoading = true;

  BookSearchDelegate() {
    _fetchBooks();
  }

  Future<void> _fetchBooks() async {
    try {
      _allBooks = await ApiService.getAllBooks();
      _isLoading = false;
    } catch (e) {
      _isLoading = false;
    }
  }

  @override
  String get searchFieldLabel => 'Search books or authors...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: Icon(Icons.clear, color: Colors.black87),
          onPressed: () {
            query = '';
          },
        )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back, color: Colors.black87),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    if (query.isEmpty) {
      final quickSearches = ['Fiction', 'Harry Potter', 'Academics', 'James Clear', 'Rich Dad Poor Dad', 'Children'];
      return Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Quick Searches', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: quickSearches.map((term) {
                return ActionChip(
                  elevation: 0,
                  label: Text(term, style: TextStyle(color: Color(0xFFFF5722), fontWeight: FontWeight.w600)),
                  backgroundColor: Color(0xFFFF5722).withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20), 
                    side: BorderSide(color: Colors.transparent)
                  ),
                  onPressed: () {
                    query = term;
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 32),
            if (_allBooks.isNotEmpty) ...[
              Text('Recommended for You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
              SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: _allBooks.take(4).map((book) {
                      return BookCard(
                        book: book,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => BookDetailScreen(book: book))
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ]
          ],
        ),
      );
    }

    final queryLower = query.toLowerCase();
    final results = _allBooks.where((book) {
      return book.title.toLowerCase().contains(queryLower) ||
             book.author.toLowerCase().contains(queryLower) ||
             book.category.toLowerCase().contains(queryLower);
    }).toList();

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
            SizedBox(height: 16),
            Text('Nothing found for "$query"', style: TextStyle(color: Colors.grey[800], fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Try spelling it differently.', style: TextStyle(color: Colors.grey, fontSize: 14)),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          spacing: 16.0,
          runSpacing: 16.0,
          children: results.map((book) {
            return BookCard(
              book: book,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BookDetailScreen(book: book))
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
