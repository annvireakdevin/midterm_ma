import 'package:flutter/material.dart';
import '../helper/style.dart';
import '../helper/pos_textform.dart';
import '../helper/primary_button.dart';
import '../enum/pos_textformfield_enum.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  static const routeName = '/register';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  String? _confirmValidator(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Please confirm your password';
    if (t != _password.text.trim()) return 'Passwords do not match';
    if (t.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final pad = EdgeInsets.symmetric(
      horizontal: AppStyle.s(context, 24),
      vertical: AppStyle.s(context, 16),
    );

    return Theme( // blue accent like photo2
      data: AppStyle.themed(context, accent: AppStyle.blue),
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              // faint background like photo2
              Positioned.fill(
                child: Image.asset('assets/images/background.png', fit: BoxFit.cover),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: SingleChildScrollView(
                  padding: pad,
                  child: ConstrainedBox(
                    constraints:
                    const BoxConstraints(maxWidth: AppStyle.maxContentWidth),
                    child: Container(
                      margin: EdgeInsets.only(top: AppStyle.s(context, 8)),
                      padding: EdgeInsets.symmetric(
                        horizontal: AppStyle.s(context, 16),
                        vertical: AppStyle.s(context, 22),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.94),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(height: AppStyle.s(context, 8)),
                            Text(
                              'Create Account',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: AppStyle.s(context, 32),
                                fontWeight: FontWeight.w800,
                                color: AppStyle.blue,
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 8)),
                            Text(
                              'Create an account so you can explore all the\nexisting jobs',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: AppStyle.s(context, 14),
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 28)),
                            PosTextForm(
                              type: PosTextFieldType.email,
                              hintText: 'Email',
                              controller: _email,
                              textInputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.email_outlined),
                            ),
                            SizedBox(height: AppStyle.s(context, 16)),
                            PosTextForm(
                              type: PosTextFieldType.password,
                              hintText: 'Password',
                              controller: _password,
                              textInputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.lock_outline),
                            ),
                            SizedBox(height: AppStyle.s(context, 16)),
                            // Confirm password with custom validator
                            PosTextForm(
                              type: PosTextFieldType.password,
                              hintText: 'Confirm Password',
                              controller: _confirm,
                              textInputAction: TextInputAction.done,
                              prefixIcon: const Icon(Icons.lock_outline),
                              validator: _confirmValidator,
                            ),
                            SizedBox(height: AppStyle.s(context, 22)),
                            PrimaryButton(
                              text: 'Sign up',
                              backgroundColor: AppStyle.blue,
                              onPressed: () {
                                final ok = _formKey.currentState!.validate();
                                if (!ok) return;
                                Navigator.pushReplacementNamed(context, '/home');
                                Navigator.pop(context); // back to Login
                              },
                            ),
                            SizedBox(height: AppStyle.s(context, 16)),
                            Center(
                              child: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  'Already have an account',
                                  style: TextStyle(color: Colors.black87),
                                ),
                              ),
                            ),
                            SizedBox(height: AppStyle.s(context, 12)),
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
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Icon(icon, size: AppStyle.s(context, 28)),
    );
  }
}
