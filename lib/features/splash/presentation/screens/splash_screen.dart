import 'package:drb_logistics_task/features/home/presentation/screens/home_screen.dart';
import 'package:drb_logistics_task/features/splash/presentation/widgets/sliding_text.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slidingAnimation;

  @override
  void initState() {
    super.initState();
    initSlidingAnimation();
    navigateToHome();
  }

  void navigateToHome() {
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  void initSlidingAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    slidingAnimation = Tween<Offset>(
      begin: const Offset(-1.5, 0), 
      end: Offset.zero, 
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,        
    ));
    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Column(
        children: [
          Lottie.asset(
            'assets/Car insurance offers loading page.json',
            width: size.width,
            height: size.height * 0.6,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 20),
          SlidingText(slidingAnimation: slidingAnimation),
        ],
      ),
    );
  }
}