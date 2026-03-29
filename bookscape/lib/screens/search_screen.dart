import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/api_service.dart';
import '../widgets/book_card.dart';
import 'book_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Book> _allBooks = [];
  List<Book> _results = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchBooks();
    _searchController.addListener(_onSearchChanged);
  }

  Future<void> _fetchBooks() async {
    try {
      final books = await ApiService.getAllBooks();
      if (mounted) {
        setState(() {
          _allBooks = books;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        _results = [];
      });
    } else {
      setState(() {
        _results = _allBooks.where((book) {
          return book.title.toLowerCase().contains(query) ||
                 book.author.toLowerCase().contains(query) ||
                 book.category.toLowerCase().contains(query);
        }).toList();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Search', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFF5722),
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.5),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search books or authors...',
                prefixIcon: const Icon(Icons.search, color: Color(0xFFFF5722)),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: _searchController.text.isNotEmpty ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _searchController.clear(),
                ) : null,
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _searchController.text.isEmpty
                    ? _buildQuickSearches()
                    : _buildResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickSearches() {
    final quickSearches = ['Fiction', 'Harry Potter', 'Academics', 'James Clear', 'Rich Dad Poor Dad', 'Children'];
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('Quick Searches', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: quickSearches.map((term) {
            return ActionChip(
              elevation: 0,
              label: Text(term, style: const TextStyle(color: Color(0xFFFF5722), fontWeight: FontWeight.w600)),
              backgroundColor: const Color(0xFFFF5722).withOpacity(0.1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Colors.transparent)),
              onPressed: () {
                _searchController.text = term;
              },
            );
          }).toList(),
        ),
        
        const SizedBox(height: 30),
        const Text('Recommended for You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        
        if (_allBooks.isNotEmpty)
          SizedBox(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _allBooks.length > 5 ? 5 : _allBooks.length,
              itemBuilder: (context, index) {
                final recommendedBook = _allBooks[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: BookCard(
                    book: recommendedBook,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => BookDetailScreen(book: recommendedBook))
                    )
                  ),
                );
              },
            )
          )
      ],
    );
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text('Nothing found for "${_searchController.text}"', style: TextStyle(color: Colors.grey[800], fontSize: 18, fontWeight: FontWeight.bold)),
            const Text('Try spelling it differently.', style: TextStyle(color: Colors.grey, fontSize: 14)),
          ],
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        spacing: 16.0,
        runSpacing: 16.0,
        children: _results.map((book) {
          return BookCard(
            book: book,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => BookDetailScreen(book: book))
            ),
          );
        }).toList(),
      ),
    );
  }
}
