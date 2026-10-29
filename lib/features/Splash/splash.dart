import 'package:flutter/material.dart';
import 'package:wally/features/Home/home.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Home()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/categories/real_madrid/rm6.jpg",
              fit: BoxFit.cover,
            ),
          ),
          // Darker overlay (was 0.35)
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.65),
            ),
          ),
          // App logo instead of text
          Center(
            child: Image.asset(
              "assets/images/applogo_wbg.png",
              width: 180,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
              const SizedBox(width: 180, height: 180),
            ),
          ),
        ],
      ),
    );
  }
}