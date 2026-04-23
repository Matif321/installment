import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../auth/login_screen.dart';
import '../main_layout.dart';
import '../../viewmodels/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..forward();
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _verifyAuth();
  }

  Future<void> _verifyAuth() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    
    final isAuth = await Provider.of<AuthProvider>(context, listen: false).tryAutoLogin();
    
    if (isAuth && mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainLayout()),
      );
    } else if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.headerGradient,
        ),
        child: Center(
          child: FadeTransition(
  opacity: _animation,
  child: Column(
    children: [

      
      const Spacer(),

    
      ScaleTransition(
        scale: _animation,
        child: Image.asset(
          'assets/images/logo.png',
          height: 460, // 
        ),
      ),

      const SizedBox(height: 20),

      
      Align(
        alignment: Alignment.topCenter,
        child: Text(
          'Installment Manager',
          style: GoogleFonts.raleway(
            textStyle: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),

      /// BOTTOM SPACE
      const Spacer(),

      /// TAGLINE (optional but professional)
      const Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: Text(
          'Manage your business smartly',
          style: TextStyle(color: Colors.white70),
        ),
      ),
    ],
  ),
),
        ),
      ),
    );
  }
}
