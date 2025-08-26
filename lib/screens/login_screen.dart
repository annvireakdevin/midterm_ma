import 'package:flutter/material.dart';
import '../helper/style.dart';
import '../helper/pos_textform.dart';
import '../helper/primary_button.dart';
import '../enum/pos_textformfield_enum.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.symmetric(
      horizontal: AppStyle.s(context, 24),
      vertical: AppStyle.s(context, 16),
    );

    return Theme( // brown accent like photo1
      data: AppStyle.themed(context, accent: AppStyle.brown),
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset('assets/images/background.png', fit: BoxFit.cover),
              ),
              Center(
                child: SingleChildScrollView(
                  padding: pad,
                  child: ConstrainedBox(
                    constraints:
                    const BoxConstraints(maxWidth: AppStyle.maxContentWidth),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppStyle.s(context, 16),
                        vertical: AppStyle.s(context, 22),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(height: AppStyle.s(context, 8)),
                            Text(
                              'Login here',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: AppStyle.s(context, 34),
                                fontWeight: FontWeight.w800,
                                color: AppStyle.blue,
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 8)),
                            Text(
                              "Welcome back you’ve\nbeen missed!",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: AppStyle.s(context, 18),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 28)),
                            PosTextForm(
                              type: PosTextFieldType.email,
                              label: 'Email',
                              hintText: 'Email',
                              controller: _email,
                              textInputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.email_outlined),
                            ),
                            SizedBox(height: AppStyle.s(context, 16)),
                            PosTextForm(
                              type: PosTextFieldType.password,
                              label: 'Password',
                              hintText: 'Password',
                              controller: _password,
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(Icons.lock_outline),
                            ),
                            SizedBox(height: AppStyle.s(context, 8)),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {},
                                child: const Text(
                                  'Forgot your password?',
                                  style: TextStyle(color: AppStyle.blue),
                                ),
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 8)),
                            PrimaryButton(
                              backgroundColor: AppStyle.blue,
                              text: 'Sign in',
                              onPressed: () {
                                final ok = _formKey.currentState!.validate();
                                if (!ok) return;
                                Navigator.pushReplacementNamed(context, '/home');
                              },
                            ),
                            SizedBox(height: AppStyle.s(context, 16)),
                            Center(
                              child: TextButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                      context, RegisterScreen.routeName);
                                },
                                child: const Text(
                                  'Create new account',
                                  style: TextStyle(color: Colors.black87),
                                ),
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 10)),
                            Center(
                              child: Text(
                                'Or continue with',
                                style:
                                TextStyle(fontSize: AppStyle.s(context, 14)),
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 12)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _SocialIcon(icon: Icons.g_mobiledata),
                                SizedBox(width: AppStyle.s(context, 16)),
                                _SocialIcon(icon: Icons.facebook_outlined),
                                SizedBox(width: AppStyle.s(context, 16)),
                                _SocialIcon(icon: Icons.apple),
                              ],
                            ),
                            SizedBox(height: AppStyle.s(context, 16)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final size = AppStyle.s(context, 56);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppStyle.fill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppStyle.border),
      ),
      child: Icon(icon, size: AppStyle.s(context, 28)),
    );
  }
}
