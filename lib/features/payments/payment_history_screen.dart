import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../viewmodels/customer_provider.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Payment History', style: GoogleFonts.raleway(
          textStyle: TextStyle(color: AppColors.textPrimary),
        )),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, provider, child) {
          final payments = provider.allPayments;
          if (payments.isEmpty) {
            return  Center(child: Text("No payments have been recorded yet.", style: GoogleFonts.raleway(
              textStyle: TextStyle(color: Colors.grey),
            )));
          }
          // Sort payments by newest
          payments.sort((a, b) => b.date.compareTo(a.date));

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: payments.length,
            itemBuilder: (context, index) {
              final p = payments[index];
              final customer = provider.customers.firstWhere((c) => c.id == p.customerId);
              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: CircleAvatar(
                    backgroundColor: Colors.green.withOpacity(0.1),
                    child: const Icon(Icons.arrow_downward, color: Colors.green),
                  ),
                  title: Text(customer.name, style: GoogleFonts.raleway(
                    textStyle: TextStyle(fontWeight: FontWeight.bold),
                  )),
                  subtitle: Text(
                    '${p.date.day}/${p.date.month}/${p.date.year} - Rem: Rs. ${p.remainingAfterPayment.toStringAsFixed(0)}',
                    style: GoogleFonts.raleway(
                      textStyle: TextStyle(fontSize: 12),
                    ),
                  ),
                  trailing: Text('+ Rs. ${p.amount.toStringAsFixed(0)}', style: GoogleFonts.raleway(
                    textStyle: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)
                  )),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
