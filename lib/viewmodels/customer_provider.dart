import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/customer_model.dart';
import '../core/constants/api_constants.dart';

class CustomerProvider with ChangeNotifier {
  String? authToken;
  List<Customer> _customers = [];
  List<Payment> _payments = [];

  void updateToken(String? token) {
    authToken = token;
  }

  List<Customer> get customers => _customers;
  List<Payment> get allPayments => [..._payments];

  double get grandTotalAmount => _customers.fold(0, (sum, item) => sum + item.totalAmount);
  double get grandTotalRemaining => _customers.fold(0, (sum, item) => sum + item.remainingAmount);
  double get grandTotalPaid {
    double downPayments = _customers.fold(0, (sum, item) => sum + item.downPayment);
    double paymentsMade = _payments.fold(0, (sum, item) => sum + item.amount);
    return downPayments + paymentsMade;
  }

  Future<void> fetchCustomers() async {
    if (authToken == null || authToken!.isEmpty) return;
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}/customers'),
        headers: {
          'Authorization': 'Bearer $authToken',
        },
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _customers = data.map((json) => Customer.fromJson(json)).toList();
        notifyListeners();
      }
    } catch (error) {
      print(error);
    }
  }

  // Add Customer Logic via HTTP
  Future<void> addCustomer(Customer customer) async {
    if (authToken == null || authToken!.isEmpty) throw Exception('Not authenticated');
    
    try {
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}/customers'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
        body: json.encode({
          'name': customer.name,
          'fatherName': customer.fatherName,
          'cnic': customer.cnic,
          'phone': customer.phone,
          'productName': customer.productName,
          'totalAmount': customer.totalAmount,
          'downPayment': customer.downPayment,
          'interestPercentage': customer.interestPercentage,
        }),
      );

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body);
        _customers.insert(0, Customer.fromJson(responseData));
        notifyListeners();
      } else {
        throw Exception(json.decode(response.body)['message'] ?? 'Failed to add customer');
      }
    } catch (error) {
      throw error;
    }
  }

  // Add Payment & Recalculate
  void addPayment(String customerId, double amountPaid) {
    int index = _customers.indexWhere((c) => c.id == customerId);
    if (index != -1) {
      Customer customer = _customers[index];
      
      // Calculate Math
      // Remaining = Total - Paid - (For simplified scope, remaining here incorporates it)
      // Actually: Remaining = Current Remaining - amountPaid
      double newRemaining = customer.remainingAmount - amountPaid;
      
      // Apply interest if you calculate interest continually, 
      // or if it's flat, just record the remaining amount.
      // Let's assume straight calculation:
      if (newRemaining < 0) newRemaining = 0;

      // Update Customer
      _customers[index] = Customer(
        id: customer.id,
        name: customer.name,
        fatherName: customer.fatherName,
        cnic: customer.cnic,
        phone: customer.phone,
        productName: customer.productName,
        totalAmount: customer.totalAmount,
        downPayment: customer.downPayment,
        remainingAmount: newRemaining,
        interestPercentage: customer.interestPercentage,
      );

      // Save Payment History
      _payments.add(Payment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        customerId: customerId,
        amount: amountPaid,
        date: DateTime.now(),
        remainingAfterPayment: newRemaining,
      ));

      notifyListeners();
    }
  }

  List<Payment> getPaymentsForCustomer(String customerId) {
    return _payments.where((p) => p.customerId == customerId).toList();
  }
}
