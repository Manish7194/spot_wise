import 'package:flutter/material.dart';
import 'dart:async';

import 'package:spot_wise/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Animation<double>? _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize the animation controller
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // 3-second animation
    );

    // Define the fade-in animation
    _fadeAnimation = CurvedAnimation(
      parent: _animationController!,
      curve: Curves.easeIn,
    );

    // Start the animation
    _animationController!.forward();

    // Navigate to the next screen after 3 seconds (when the animation ends)
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AuthWrapper()),
      );
    });
  }

  @override
  void dispose() {
    // Dispose the animation controller when the widget is disposed
    _animationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          // Background color or image
          Container(
            color: Colors.blueAccent,
          ),
          // Fade-in animation for logo and text
          FadeTransition(
            opacity: _fadeAnimation!,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image.asset(
                  'Assets/images/parkwise_logo.png', // Correct path to the image
                  width: 150,
                  height: 150,
                ), // Ensure the path is correct
                const SizedBox(height: 20),
                const Text(
                  'ParkWhizz',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
