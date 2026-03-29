import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import '../models/user.dart';
import '../models/book.dart';

class UserProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  UserModel? _currentUser;
  
  UserModel? get currentUser => _currentUser;
  List<Order> get currentOrders => _currentUser?.orderHistory ?? [];
  List<Address> get addresses => _currentUser?.addresses ?? [];

  bool get isLoggedIn => _currentUser != null;

  UserProvider() {
    _auth.authStateChanges().listen((User? user) {
      if (user != null) {
        _loadUserData(user.uid);
      } else {
        _currentUser = null;
        notifyListeners();
      }
    });
  }

  Future<void> signup(String name, String email, String password) async {
    try {
      UserCredential cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      
      // Initialize firestore doc
      await _firestore.collection('users').doc(cred.user!.uid).set({
        'name': name,
        'email': email,
        'mobile': '',
        'addresses': [],
      });
      
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      throw Exception('Invalid email or password');
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  Future<void> _loadUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection('users').doc(uid).get();
      
      if (!doc.exists) {
        // Document didn't get created (e.g., interrupted sign up)
        await _firestore.collection('users').doc(uid).set({
          'name': _auth.currentUser?.email?.split('@')[0] ?? 'User',
          'email': _auth.currentUser?.email ?? '',
          'mobile': '',
          'addresses': [],
        });
        doc = await _firestore.collection('users').doc(uid).get();
      }

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
      
      List<Address> loadedAddresses = [];
      if (data['addresses'] != null) {
        int i = 0;
        for (var addr in data['addresses']) {
          loadedAddresses.add(Address(id: i++, text: addr));
        }
      }

      // Load Orders (Storing orders in subcollection)
      QuerySnapshot ordersSnapshot = await _firestore.collection('users').doc(uid).collection('orders').orderBy('date', descending: true).get();
      List<Order> loadedOrders = [];
      
      for (var orderDoc in ordersSnapshot.docs) {
        final oData = orderDoc.data() as Map<String, dynamic>;
        
        List<Book> items = [];
        for(var item in oData['items']) {
          items.add(Book(
            id: item['book_id'],
            title: item['title'],
            author: '',
            category: '',
            price: (item['price'] as num).toDouble(),
            discount: 0,
            imageUrl: item['image_url'] ?? '',
          ));
        }

        loadedOrders.add(Order(
          id: orderDoc.id,
          date: (oData['date'] as Timestamp).toDate(),
          status: oData['status'],
          totalAmount: (oData['totalAmount'] as num).toDouble(),
          items: items,
        ));
      }

      _currentUser = UserModel(
        id: uid,
        name: data['name'] ?? '',
        email: data['email'] ?? '',
        mobile: data['mobile'] ?? '',
        addresses: loadedAddresses,
        orderHistory: loadedOrders,
      );
      notifyListeners();
    }
  } catch (e) {
    print("Error loading user data: $e");
  }
}

  Future<void> addAddress(String text) async {
    if (_currentUser == null) return;
    
    // Add to Firestore array
    await _firestore.collection('users').doc(_currentUser!.id).update({
      'addresses': FieldValue.arrayUnion([text])
    });
    
    await _loadUserData(_currentUser!.id);
  }

  Future<void> deleteAddress(int index) async {
    if (_currentUser == null || index < 0 || index >= _currentUser!.addresses.length) return;
    
    String textToRemove = _currentUser!.addresses[index].text;
    await _firestore.collection('users').doc(_currentUser!.id).update({
      'addresses': FieldValue.arrayRemove([textToRemove])
    });
    
    await _loadUserData(_currentUser!.id);
  }

  Future<void> addOrder(Order order) async {
    if (_currentUser == null) return;
    
    final itemsMap = order.items.map((b) => {
      'book_id': b.id,
      'title': b.title,
      'price': b.price,
      'image_url': b.imageUrl,
    }).toList();

    await _firestore.collection('users').doc(_currentUser!.id).collection('orders').add({
      'date': Timestamp.fromDate(order.date),
      'status': order.status,
      'totalAmount': order.totalAmount,
      'items': itemsMap,
    });
    
    await _loadUserData(_currentUser!.id);
  }

  Future<void> saveUser(String name, String email, String phone, String address) async {
     // Optional fallback for legacy compatibility
     if (_currentUser != null) {
       await _firestore.collection('users').doc(_currentUser!.id).update({
         'name': name
       });
       await _loadUserData(_currentUser!.id);
     }
  }

  Future<void> updateProfile(String name, String email, String mobile) async {
    if (_currentUser == null) return;
    try {
      if (email != _currentUser!.email && _auth.currentUser != null) {
        await _auth.currentUser!.verifyBeforeUpdateEmail(email);
      }
      await _firestore.collection('users').doc(_currentUser!.id).update({
        'name': name,
        'email': email,
        'mobile': mobile,
      });
      await _loadUserData(_currentUser!.id);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
