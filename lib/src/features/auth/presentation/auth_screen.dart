import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../core/localization/app_localization.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _phoneController = TextEditingController(text: '+218');
  final _otpController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    setState(() => _loading = true);
    final auth = GidashScope.of(context).auth;
    await auth.loginWithPhone(
      phone: _phoneController.text.trim(),
      otp: _otpController.text.trim(),
    );
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalization.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(t.loginTitle)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: t.phoneNumberLabel),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: t.otpLabel),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _loading ? null : _onLogin,
                child: Text(_loading ? '...' : t.loginButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
