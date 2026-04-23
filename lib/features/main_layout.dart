import 'package:flutter/material.dart';
import '../core/widgets/custom_bottom_nav.dart';
import 'dashboard/dashboard_screen.dart';
import 'customer/customer_list_screen.dart';
import 'customer/add_customer_screen.dart';
import 'payments/payment_history_screen.dart';
import 'profile/profile_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const CustomerListScreen(),
    const PaymentHistoryScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onAddPaymentTapped() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddCustomerScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
        onAddTapped: _onAddPaymentTapped,
      ),
    );
  }
}
