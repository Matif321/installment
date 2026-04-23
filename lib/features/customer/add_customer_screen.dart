import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/customer_provider.dart';
import '../../models/customer_model.dart';

class AddCustomerScreen extends StatefulWidget {
  const AddCustomerScreen({Key? key}) : super(key: key);

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _fatherNameCtrl = TextEditingController();
  final _cnicCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _productCtrl = TextEditingController();
  final _totalCtrl = TextEditingController();
  final _downCtrl = TextEditingController();
  final _interestCtrl = TextEditingController();

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Add Customer',
            style: GoogleFonts.raleway(
              textStyle: TextStyle(color: AppColors.textPrimary),
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildField(_nameCtrl, 'Full Name'),
              _buildField(_fatherNameCtrl, 'Father Name'),
              _buildField(_cnicCtrl, 'CNIC Number'),
              _buildField(_phoneCtrl, 'Phone Number'),
              _buildField(_productCtrl, 'Product Name'),
              Row(
                children: [
                  Expanded(
                    child: _buildField(
                      _totalCtrl,
                      'Total Amount',
                      isNumber: true,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildField(
                      _downCtrl,
                      'Down Payment',
                      isNumber: true,
                    ),
                  ),
                ],
              ),
              _buildField(
                _interestCtrl,
                'Interest % (Optional)',
                isNumber: true,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _isLoading ? null : _saveCustomer,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'Save Customer',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (v) => v!.isEmpty ? 'Required field' : null,
      ),
    );
  }

  void _saveCustomer() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        double total = double.parse(_totalCtrl.text);
        double down = double.parse(_downCtrl.text);
        double interest = _interestCtrl.text.isEmpty
            ? 0
            : double.parse(_interestCtrl.text);

        double remaining = total - down;
        // Apply initial interest if any
        double interestAmount = remaining * (interest / 100);
        remaining += interestAmount;

        final newCustomer = Customer(
          id: '', // Backend will generate this
          name: _nameCtrl.text,
          fatherName: _fatherNameCtrl.text,
          cnic: _cnicCtrl.text,
          phone: _phoneCtrl.text,
          productName: _productCtrl.text,
          totalAmount: total,
          downPayment: down,
          remainingAmount: remaining,
          interestPercentage: interest,
        );

        await Provider.of<CustomerProvider>(
          context,
          listen: false,
        ).addCustomer(newCustomer);

        if (mounted) {
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(e.toString())));
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }
}
