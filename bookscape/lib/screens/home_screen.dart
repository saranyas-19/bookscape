import 'package:flutter/material.dart';
import 'dart:async';
import '../services/api_service.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import 'book_detail_screen.dart';
import 'cart_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Book> _newReleases = [];
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _fetchBooks();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _fetchBooks() async {
    try {
      final books = await ApiService.getAllBooks();
      if (mounted) {
        setState(() {
          _newReleases = books.take(10).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  void _onBookSelected(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BookDetailScreen(book: book)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.book, color: Colors.white),
            SizedBox(width: 8),
            Text('Bookscape',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
        backgroundColor: const Color(0xFFFF5722),
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.5),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => SearchScreen()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => CartScreen()));
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFDFD1),
              Colors.white
            ], // Subtle soft peach gradient
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.grey.shade200,
                child: const Text(
                  'Same Day & Next Day Delivery Available',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFFFF5722)),
                ),
              ),

              // Floating Image Cards replacing the listview
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: AutoSwitchingFeatureCard(
                        title: 'Offers',
                        subtitle: 'Up to 50%',
                        imageUrls: const [
                          'http://127.0.0.1:5000/static/images/off1.jpg',
                          'http://127.0.0.1:5000/static/images/off2.jpg',
                          'http://127.0.0.1:5000/static/images/off3.webp'
                        ],
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AutoSwitchingFeatureCard(
                        title: "Discounts",
                        subtitle: "Flat 20%",
                        imageUrls: const [
                          "http://127.0.0.1:5000/static/images/dis1.jpg",
                          "http://127.0.0.1:5000/static/images/dis2.webp",
                          "http://127.0.0.1:5000/static/images/dis3.webp"
                        ],
                        color: Colors.purpleAccent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AutoSwitchingFeatureCard(
                        title: 'Trending',
                        subtitle: 'New',
                        imageUrls: const [
                          'http://127.0.0.1:5000/static/images/new2.webp',
                          'http://127.0.0.1:5000/static/images/new3.webp',
                          'http://127.0.0.1:5000/static/images/new1.webp'
                        ],
                        color: Colors.orangeAccent,
                      ),
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text('New Releases',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        color: Colors.black87)),
              ),

              _isLoading
                  ? const SizedBox(
                      height: 280,
                      child: Center(
                          child: CircularProgressIndicator(
                              color: Color(0xFFFF5722))))
                  : _error.isNotEmpty
                      ? SizedBox(
                          height: 280,
                          child: Center(child: Text('Error: $_error')))
                      : SizedBox(
                          height: 310,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _newReleases.length,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: BookCard(
                                    book: _newReleases[index],
                                    onTap: () =>
                                        _onBookSelected(_newReleases[index])),
                              );
                            },
                          ),
                        ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class AutoSwitchingFeatureCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<String> imageUrls;
  final Color color;

  const AutoSwitchingFeatureCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.imageUrls,
    required this.color,
  }) : super(key: key);

  @override
  _AutoSwitchingFeatureCardState createState() =>
      _AutoSwitchingFeatureCardState();
}

class _AutoSwitchingFeatureCardState extends State<AutoSwitchingFeatureCard> {
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.imageUrls.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(16), boxShadow: [
        BoxShadow(
          color: widget.color.withOpacity(0.3),
          spreadRadius: 1,
          blurRadius: 8,
          offset: const Offset(0, 4),
        )
      ]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 800),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Image.network(
                widget.imageUrls[_currentIndex],
                key: ValueKey<int>(_currentIndex),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          letterSpacing: 0.5)),
                  const SizedBox(height: 2),
                  Text(widget.subtitle,
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
