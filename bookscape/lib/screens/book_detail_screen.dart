import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  BookDetailScreen({required this.book});

  @override
  _BookDetailScreenState createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  int quantity = 1;

  void _addToCart() {
    final cart = Provider.of<CartProvider>(context, listen: false);
    for(int i = 0; i < quantity; i++){
      cart.addItem(widget.book);
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added to Cart!')));
  }

  @override
  Widget build(BuildContext context) {
    double finalPrice = widget.book.price - (widget.book.price * (widget.book.discount / 100));

    void _buyNow() {
      List<Book> items = [];
      for(int i = 0; i < quantity; i++){
        items.add(widget.book);
      }
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CheckoutScreen(directItems: items)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFFFF5722),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined), 
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen()));
            }
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFDFD1), Colors.white],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: SingleChildScrollView(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final bool isDesktop = constraints.maxWidth > 800;
                  
                  final imageSection = Container(
                    height: isDesktop ? 600 : 350,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: isDesktop 
                          ? BorderRadius.circular(40) 
                          : const BorderRadius.only(
                              bottomLeft: Radius.circular(40),
                              bottomRight: Radius.circular(40),
                            ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Hero(
                        tag: 'book_image_${widget.book.id}',
                        child: Container(
                          decoration: const BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 15,
                                offset: Offset(5, 5),
                              ),
                            ]
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              widget.book.imageUrl,
                              fit: BoxFit.cover,
                              height: isDesktop ? 400 : 280,
                              width: isDesktop ? 260 : 190,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );

                  final detailSection = Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.book.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                        const SizedBox(height: 8),
                        Text('By ${widget.book.author}', style: const TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 20),
                        
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDECE8),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text('Format: Hardcover', style: TextStyle(color: Color(0xFFFF5722), fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Text('\$${finalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFFF5722))),
                            const SizedBox(width: 12),
                            if (widget.book.discount > 0)
                              Text('\$${widget.book.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, color: Colors.grey, decoration: TextDecoration.lineThrough)),
                          ],
                        ),
                        const SizedBox(height: 30),
                        
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 3)),
                            ]
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Quantity: ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                              IconButton(
                                icon: const Icon(Icons.remove_circle, color: Color(0xFFFF5722)),
                                onPressed: () {
                                  if (quantity > 1) setState(() => quantity--);
                                },
                              ),
                              Text('$quantity', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add_circle, color: Color(0xFFFF5722)),
                                onPressed: () {
                                  setState(() => quantity++);
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),

                        Row(
                           children: [
                             Expanded(
                               child: ElevatedButton(
                                 onPressed: _buyNow,
                                 style: ElevatedButton.styleFrom(
                                   backgroundColor: const Color(0xFFFF5722),
                                   padding: const EdgeInsets.symmetric(vertical: 18),
                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                   elevation: 4,
                                 ),
                                 child: const Text('BUY NOW', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                               ),
                             ),
                             const SizedBox(width: 16),
                             Expanded(
                               child: OutlinedButton(
                                 onPressed: _addToCart,
                                 style: OutlinedButton.styleFrom(
                                   padding: const EdgeInsets.symmetric(vertical: 18),
                                   side: const BorderSide(color: Color(0xFFFF5722), width: 2),
                                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                 ),
                                 child: const Text('ADD TO CART', style: TextStyle(color: Color(0xFFFF5722), fontSize: 18, fontWeight: FontWeight.bold)),
                               ),
                             ),
                           ]
                        )
                      ],
                    ),
                  );

                  if (isDesktop) {
                    return Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 4, child: imageSection),
                          const SizedBox(width: 60),
                          Expanded(flex: 6, child: detailSection),
                        ],
                      ),
                    );
                  } else {
                    return Column(
                      children: [imageSection, detailSection],
                    );
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
