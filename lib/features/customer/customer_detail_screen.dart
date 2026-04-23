import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../models/customer_model.dart';
import '../../viewmodels/customer_provider.dart';

class CustomerDetailScreen extends StatelessWidget {
  final Customer customer;
  
  const CustomerDetailScreen({Key? key, required this.customer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // We get real-time info from provider to keep it updated when payments happen
    return Scaffold(
      appBar: AppBar(
        title: Center(child:  Text('Customer Detail', style: GoogleFonts.raleway(
          textStyle: TextStyle(color: AppColors.textPrimary),
        ))),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, provider, child) {
          // find updated customer
          final updatedCustomer = provider.customers.firstWhere((c) => c.id == customer.id);
          final payments = provider.getPaymentsForCustomer(customer.id);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoCard(updatedCustomer),
                const SizedBox(height: 24),
                const Text('Payment History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                if (payments.isEmpty)
                  const Text("No payments made yet", style: TextStyle(color: Colors.grey))
                else
                  ...payments.map((p) => _buildPaymentTile(p)).toList(),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPaymentDialog(context),
        backgroundColor: AppColors.primaryGreen,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Add Payment", style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildInfoCard(Customer c) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(c.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: c.remainingAmount <= 0 ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  c.remainingAmount <= 0 ? 'PAID' : 'PENDING',
                  style: TextStyle(
                    color: c.remainingAmount <= 0 ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 12
                  ),
                ),
              )
            ],
          ),
          const Divider(height: 30),
          _infoRow('Total Amount', 'Rs. ${c.totalAmount.toStringAsFixed(0)}'),
          _infoRow('Down Payment', 'Rs. ${c.downPayment.toStringAsFixed(0)}'),
          _infoRow('Interest %', '${c.interestPercentage}%'),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Remaining Balance', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('Rs. ${c.remainingAmount.toStringAsFixed(0)}', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          )
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildPaymentTile(Payment p) {
    return Card(
      elevation: 0,
      color: AppColors.background,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.check_circle, color: Colors.green),
        title: Text('Paid: Rs. ${p.amount.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Rem: Rs. ${p.remainingAfterPayment.toStringAsFixed(0)}'),
        trailing: Text('${p.date.day}/${p.date.month}/${p.date.year}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ),
    );
  }

  void _showAddPaymentDialog(BuildContext context) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Payment'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Amount Paid', border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryGreen),
            onPressed: () {
              if (ctrl.text.isNotEmpty) {
                Provider.of<CustomerProvider>(context, listen: false).addPayment(customer.id, double.parse(ctrl.text));
                Navigator.pop(ctx);
              }
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          )
        ],
      )
    );
  }
}
