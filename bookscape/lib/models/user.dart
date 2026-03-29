import 'book.dart';

class Order {
  final String id;
  final DateTime date;
  final List<Book> items;
  final double totalAmount;
  final String status;

  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
    required this.status,
  });
}

class Address {
  final int id;
  final String text;

  Address({required this.id, required this.text});
}

class UserModel {
  String id;
  String name;
  String email;
  String mobile;
  List<Address> addresses;
  List<Order> orderHistory;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.addresses,
    required this.orderHistory,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      mobile: json['mobile'] ?? '',
      addresses: [],
      orderHistory: [],
    );
  }
}
