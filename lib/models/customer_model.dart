class Customer {
  final String id;
  final String name;
  final String fatherName;
  final String cnic;
  final String phone;
  final String productName;
  final double totalAmount;
  final double downPayment;
  final double remainingAmount;
  final double interestPercentage;

  Customer({
    required this.id,
    required this.name,
    required this.fatherName,
    required this.cnic,
    required this.phone,
    required this.productName,
    required this.totalAmount,
    required this.downPayment,
    required this.remainingAmount,
    required this.interestPercentage,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      fatherName: json['fatherName'] ?? '',
      cnic: json['cnic'] ?? '',
      phone: json['phone'] ?? '',
      productName: json['productName'] ?? '',
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      downPayment: (json['downPayment'] ?? 0).toDouble(),
      remainingAmount: (json['remainingAmount'] ?? 0).toDouble(),
      interestPercentage: (json['interestPercentage'] ?? 0).toDouble(),
    );
  }
}

class Payment {
  final String id;
  final String customerId;
  final double amount;
  final DateTime date;
  final double remainingAfterPayment;

  Payment({
    required this.id,
    required this.customerId,
    required this.amount,
    required this.date,
    required this.remainingAfterPayment,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['_id'] ?? json['id'] ?? '',
      customerId: json['customerId'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      date: json['date'] != null ? DateTime.parse(json['date']) : DateTime.now(),
      remainingAfterPayment: (json['remainingAfterPayment'] ?? 0).toDouble(),
    );
  }
}
