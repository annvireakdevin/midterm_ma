import 'dart:async';
import 'package:flutter/material.dart';
import '../helper/style.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // If you still want auto-advance after N seconds, set > 0
  static const int autoSeconds = 0; // 0 = no auto

  @override
  void initState() {
    super.initState();
    if (autoSeconds > 0) {
      Timer(Duration(seconds: autoSeconds), _goLogin);
    }
  }

  void _goLogin() {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, LoginScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Theme(
      data: AppStyle.themed(context, accent: AppStyle.blue),
      child: Scaffold(
        backgroundColor: AppStyle.blue, // full blue background like the mock
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppStyle.s(context, 20),
                vertical: AppStyle.s(context, 50),
              ),
              child: ConstrainedBox(
                constraints:
                const BoxConstraints(maxWidth: AppStyle.maxContentWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top bar: tiny pager indicator (left) + Skip (right)
                    Row(
                      children: [
                        // pager: one small rounded bar to mimic the screenshot


                      ],
                    ),
                    SizedBox(height: AppStyle.s(context, 28)),

                    // Headline
                    Text(
                      'Welcome to\n our app',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppStyle.s(context, 30),
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: AppStyle.s(context, 14)),

                    // Body text
                    Text(
                      "Buy from new online stores with extra,\n"
                          "single-use card numbers that won't work twice,\n"
                          "keeping your details safe even if they get exposed.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: AppStyle.s(context, 14),
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: AppStyle.s(context, 28)),

                    // Illustration
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppStyle.s(context, 6),
                      ),
                      child: AspectRatio(
                        aspectRatio: 1.05, // keeps a nice square-ish hero
                        child: Image.asset(
                          // TODO: replace with your real 3D image
                          'assets/images/onboard_cards.webp',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    SizedBox(height: AppStyle.s(context, 24)),

                    // Continue button (white pill with blue text)
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _goLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppStyle.blue,
                          elevation: 6,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                          textStyle: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                        child: const Text('Continue'),
                      ),
                    ),

                    SizedBox(height: AppStyle.s(context, 12)),
                    // iOS-style home indicator spacing in the mock; just add space
                    SizedBox(height: AppStyle.s(context, 6)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
