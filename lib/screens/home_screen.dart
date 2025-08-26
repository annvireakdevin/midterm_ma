import 'package:flutter/material.dart';
import '../helper/style.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppStyle.themed(context, accent: AppStyle.blue),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Homepage'),
          backgroundColor: AppStyle.blue,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Text(
            'Welcome to the Homepage ',
            style: TextStyle(
              fontSize: AppStyle.s(context, 20),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
