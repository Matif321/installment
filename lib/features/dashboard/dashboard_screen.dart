import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../customer/customer_list_screen.dart';
import '../customer/add_customer_screen.dart';
import '../payments/payment_history_screen.dart';
import '../../viewmodels/customer_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildHeader(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Overview', onSeeDetails: () {}),
                  const SizedBox(height: 12),
                  _buildOverviewCards(context),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Quick Actions'),
                  const SizedBox(height: 12),
                  _buildQuickActions(context),
                  const SizedBox(height: 24),
                  _buildInfoBanner(),
                  const SizedBox(height: 80), // Padding for bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120.0,
      floating: false,
      pinned: true,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.headerGradient,
        ),
        child: FlexibleSpaceBar(
          titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Text(
                      'Dashboard',
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      'Welcome back, Ali 👋',
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No new notifications')),
                      );
                    },
                    child: Stack(
                      children: [
                        const Icon(Icons.notifications_none, color: Colors.white, size: 28),
                        Positioned(
                          right: 2,
                          top: 2,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 16,
                    child: Text(
                      'A',
                      style: GoogleFonts.raleway(
                        textStyle: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, {VoidCallback? onSeeDetails}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.raleway(
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        if (onSeeDetails != null)
          GestureDetector(
            onTap: onSeeDetails,
            child: Row(
              children: [
                 Text(
                  'See Details',
                  style: GoogleFonts.raleway(
                    textStyle: TextStyle(color: AppColors.primaryGreen, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
                const Icon(Icons.arrow_forward, color: AppColors.primaryGreen, size: 16),
              ],
            ),
          )
      ],
    );
  }

  Widget _buildOverviewCards(BuildContext context) {
    return Consumer<CustomerProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _buildCard(
                title: 'Total Amount',
                amount: 'Rs. ${provider.grandTotalAmount.toStringAsFixed(0)}',
                label: 'All Time',
                icon: Icons.account_balance_wallet,
                gradient: AppColors.blueGradient,
              ),
              const SizedBox(width: 16),
              _buildCard(
                title: 'Total Paid',
                amount: 'Rs. ${provider.grandTotalPaid.toStringAsFixed(0)}',
                label: 'Paid',
                icon: Icons.savings,
                gradient: AppColors.greenGradient,
              ),
              const SizedBox(width: 16),
              _buildCard(
                title: 'Remaining Amount',
                amount: 'Rs. ${provider.grandTotalRemaining.toStringAsFixed(0)}',
                label: 'Pending',
                icon: Icons.access_time_filled,
                gradient: AppColors.orangeGradient,
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildCard({
    required String title,
    required String amount,
    required String label,
    required IconData icon,
    required LinearGradient gradient,
  }) {
    return Container(
        width: 140,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: gradient.colors.first.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
          ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
             SizedBox(height: 16),
            Text(title, style:  TextStyle(color: Colors.white70, fontSize: 11)),
            const SizedBox(height: 4),
            Text(amount, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
            )
          ],
        ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionItem(Icons.group, 'Manage\nCustomers', Colors.purpleAccent, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerListScreen()));
        }),
        _buildActionItem(Icons.receipt_long, 'Add\nPayment', Colors.blue, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AddCustomerScreen()));
        }),
        _buildActionItem(Icons.history_edu, 'Payment\nHistory', Colors.orange, () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentHistoryScreen()));
        }),
        _buildActionItem(Icons.bar_chart, 'Reports', Colors.deepPurple, () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reports coming soon')));
        }),
      ],
    );
  }

  Widget _buildActionItem(IconData icon, String label, Color iconBg, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Icon(icon, color: iconBg, size: 28),
            ),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style:  GoogleFonts.raleway(
              textStyle: TextStyle(fontSize: 10, color: AppColors.textPrimary, fontWeight: FontWeight.w500)
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryGreen.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Track Payments Easily", style: GoogleFonts.raleway(
                  textStyle: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
                )),
                const SizedBox(height: 4),
                Text("Manage customers and grow your business", style: GoogleFonts.raleway(
                  textStyle: TextStyle(fontSize: 12),
                )),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child:  Text("Get Started", style: GoogleFonts.raleway(textStyle: TextStyle(fontSize: 12))),
                )
              ],
            ),
          ),
          const Icon(Icons.close, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}
