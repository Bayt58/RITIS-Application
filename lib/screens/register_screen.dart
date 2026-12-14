import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Widget field(String label, String hint, {bool secret = false}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          FieldLabel(label),
          TextField(obscureText: secret, decoration: InputDecoration(hintText: hint,
              suffixIcon: secret ? const Icon(Icons.visibility_outlined) : null)),
        ]);
    return Scaffold(
      appBar: AppBar(title: const Text('Register', style: TextStyle(fontSize: 14))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Center(child: RitisLogo()),
          const SizedBox(height: 20),
          Text('Create Account', style: Theme.of(context).textTheme.headlineSmall),
          const Text('Join RITIS Client Portal', style: TextStyle(color: AppColors.muted, fontSize: 13)),
          field('Full Name', 'Enter your full name'),
          field('Company Name', 'Enter your company name'),
          field('Phone Number', 'Enter your phone number'),
          field('Email Address', 'Enter your email address'),
          field('Password', '••••••••', secret: true),
          field('Confirm Password', '••••••••', secret: true),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false),
            child: const Text('Create Account')),
          const SizedBox(height: 12),
          Center(child: GestureDetector(onTap: () => Navigator.pop(context),
            child: const Text.rich(TextSpan(text: 'Already have account? ', style: TextStyle(fontSize: 12),
              children: [TextSpan(text: 'Sign In', style: TextStyle(color: AppColors.primary))])))),
        ]),
      ),
    );
  }
}
