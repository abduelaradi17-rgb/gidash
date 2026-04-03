import 'package:flutter/material.dart';

import '../../../app.dart';
import '../../../core/localization/app_localization.dart';
import '../../../core/theme/gidash_brand.dart';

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
    try {
      await auth.loginWithPhone(
        phone: _phoneController.text.trim(),
        otp: _otpController.text.trim(),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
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
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 8),
              Center(
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/branding/gidash_logo.jpeg',
                        height: 72,
                        width: 72,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 72,
                          width: 72,
                          decoration: BoxDecoration(
                            color: GidashBrand.primaryPurple,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.storefront, color: Colors.white, size: 34),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(t.appName, style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Text(
                      'سوقك المحلي في طرابلس وبنغازي',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                t.loginTitle,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: GidashBrand.primaryPurple),
              ),
              const SizedBox(height: 12),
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
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _loading ? null : _onLogin,
                icon: const Icon(Icons.login),
                label: Text(_loading ? '...' : t.loginButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
