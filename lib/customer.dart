class Customer {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String image;
  final double balance;

  Customer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.image,
    required this.balance,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['CustomerId'] ?? 0,
      name: json['CustomerName'] ?? '',
      email: json['Email'] ?? '',
      phone: json['Phone'] ?? '',
      image: json['Image'] ?? '', // relative path from API
      balance: double.tryParse(json['Balance'].toString()) ?? 0.0,
    );
  }
}
