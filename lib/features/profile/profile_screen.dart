import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../auth/login_screen.dart';
import '../../viewmodels/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Profile', style: GoogleFonts.raleway(
          textStyle: TextStyle(color: AppColors.textPrimary),
        )),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.settings, color: AppColors.textPrimary), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primaryGreen,
                    child: Text('A', style: TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: const Icon(Icons.edit, color: AppColors.primaryGreen, size: 20),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),
            Consumer<AuthProvider>(
              builder: (context, auth, _) => Column(
                children: [
                  Text(auth.userName ?? 'User Name', style: GoogleFonts.raleway(
                    textStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  )),
                   Text('member@fintech.com', style: GoogleFonts.raleway(
                    textStyle: TextStyle(color: Colors.grey),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _buildProfileMenu(context, Icons.person_outline, 'Edit Profile'),
            _buildProfileMenu(context, Icons.security, 'Security & Password'),
            _buildProfileMenu(context, Icons.help_outline, 'Help & Support'),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await Provider.of<AuthProvider>(context, listen: false).logout();
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                    }
                  },
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  label:  Text('Logout', style: GoogleFonts.raleway(
                    textStyle: TextStyle(color: Colors.redAccent, fontSize: 16),
                  )),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent.withOpacity(0.1),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileMenu(BuildContext context, IconData icon, String title) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: AppColors.background, shape: BoxShape.circle),
        child: Icon(icon, color: AppColors.primaryGreen),
      ),
      title: Text(title, style: GoogleFonts.raleway(
        textStyle: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      )),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$title tapped!')));
      },
    );
  }
}
