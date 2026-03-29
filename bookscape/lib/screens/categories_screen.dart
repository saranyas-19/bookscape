import 'package:flutter/material.dart';
import 'category_books_screen.dart';
import 'search_delegate.dart';
import 'cart_screen.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "Academics", "icon": Icons.menu_book, "colors": [Color(0xFF4A00E0), Color(0xFF8E2DE2)]},
    {"name": "Fiction", "icon": Icons.auto_awesome, "colors": [Color(0xFFf12711), Color(0xFFf5af19)]},
    {"name": "Non Fiction", "icon": Icons.psychology, "colors": [Color(0xFF11998e), Color(0xFF38ef7d)]},
    {"name": "Children", "icon": Icons.child_care, "colors": [Color(0xFFff9966), Color(0xFFff5e62)]},
    {"name": "Young Adults", "icon": Icons.groups, "colors": [Color(0xFF00B4DB), Color(0xFF0083B0)]},
    {"name": "Comics & Graphic Novels", "icon": Icons.grid_view, "colors": [Color(0xFFDA22FF), Color(0xFF9733EE)]},
    {"name": "Languages", "icon": Icons.translate, "colors": [Color(0xFFFDC830), Color(0xFFF37335)]},
    {"name": "YT Educators", "icon": Icons.video_library, "colors": [Color(0xFF2193b0), Color(0xFF6dd5ed)]},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Categories', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFF5722),
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.5),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              showSearch(context: context, delegate: BookSearchDelegate());
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white), 
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen()));
            }
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,     // Exactly 4 per row
                  childAspectRatio: 1.5, // Wider rectangular shape so they fit on screen without vertical scrolling
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                ),
                itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CategoryBooksScreen(categoryName: cat['name']),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: cat['colors'],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: cat['colors'][0].withOpacity(0.4),
                              spreadRadius: 2,
                              blurRadius: 10,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                cat['icon'],
                                color: Colors.white,
                                size: 36,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                cat['name'],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  letterSpacing: 0.5,
                                  shadows: [
                                     Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(1, 1))
                                  ]
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
      ),
    );
  }
}
