import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/cart_provider.dart';
import '../providers/user_provider.dart';
import '../models/user.dart';
import '../models/book.dart';
class CheckoutScreen extends StatefulWidget {
  final List<Book>? directItems;

  const CheckoutScreen({Key? key, this.directItems}) : super(key: key);

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPaymentMethod = 'Card';
  Address? _selectedAddress;
  bool _isLoading = false;

  void _processPayment() async {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    if (_selectedAddress == null) {
      _showNotification('Error', 'Please select a delivery address.', Colors.red);
      return;
    }

    setState(() => _isLoading = true);
    
    // Simulate Out of Stock randomly (10% chance)
    if (Random().nextDouble() < 0.1) {
      setState(() => _isLoading = false);
      _showNotification('Out of Stock', 'One of your items is out of stock. Please remove it to continue.', Colors.orange);
      return;
    }

    // Simulate Network/Processing Delay
    await Future.delayed(const Duration(seconds: 2));

    final itemsToBuy = widget.directItems ?? List.from(cart.items);
    final totalAmountToPay = widget.directItems != null
        ? widget.directItems!.fold<double>(
            0.0,
            (sum, item) => sum + (item.price - (item.price * (item.discount / 100))))
        : cart.totalAmount;

    final newOrder = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      items: itemsToBuy,
      totalAmount: totalAmountToPay,
      status: 'Confirmed ✅',
    );
    
    await userProvider.addOrder(newOrder);

    setState(() => _isLoading = false);
    
    _showNotification('Order Confirmed ✅', 'Your payment was successful.', Colors.green);
    
    if (widget.directItems == null) {
      cart.clear();
    }
    // Navigate straight to Orders or Account? Requirement: "Show 'Order Confirmed', store order in backend" 
    Navigator.pop(context); // just pop the checkout screen
  }

  void _showNotification(String title, String body, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        backgroundColor: color,
        elevation: 10,
        content: Row(
          children: [
            const Icon(Icons.notifications_active, color: Colors.white),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(body, style: const TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Checkout', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Delivery Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (user != null && user.addresses.isEmpty)
              const Text('No addresses found. Please add one in the Account tab.', style: TextStyle(color: Colors.red)),
            if (user != null)
              ...user.addresses.map((address) => RadioListTile<Address>(
                title: Text(address.text),
                value: address,
                groupValue: _selectedAddress,
                onChanged: (val) => setState(() => _selectedAddress = val),
                 activeColor: const Color(0xFFFF5722),
              )),
              
            const SizedBox(height: 30),
            
            const Text('Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...['Card', 'UPI', 'COD'].map((method) => RadioListTile<String>(
              title: Text(method),
              value: method,
              groupValue: _selectedPaymentMethod,
              onChanged: (val) => setState(() => _selectedPaymentMethod = val!),
              activeColor: const Color(0xFFFF5722),
            )),
            
            const SizedBox(height: 40),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ]
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(
                    '\$${(widget.directItems != null ? widget.directItems!.fold<double>(0.0, (sum, item) => sum + (item.price - (item.price * (item.discount / 100)))) : cart.totalAmount).toStringAsFixed(2)}', 
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFFF5722))
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            ElevatedButton(
              onPressed: (_isLoading || (widget.directItems == null && cart.items.isEmpty)) ? null : _processPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF5722),
                disabledBackgroundColor: Colors.grey.shade300,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 3,
              ),
              child: _isLoading 
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                      SizedBox(width: 12),
                      Text('PROCESSING...', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    ],
                  )
                : const Text('PAY NOW', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
            )
          ],
        ),
      ),
    );
  }
}
