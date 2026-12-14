import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _hide = true;
  final _form = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: 24),
              const Center(child: RitisLogo(size: 24)),
              const SizedBox(height: 36),
              Text('Sign In', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              const Text('Please enter your details to sign in.',
                  style: TextStyle(color: AppColors.muted, fontSize: 13)),
              const FieldLabel('Email'),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(hintText: 'Enter your email'),
                validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null),
              const FieldLabel('Password'),
              TextFormField(
                obscureText: _hide,
                decoration: InputDecoration(
                  hintText: '••••••••',
                  suffixIcon: IconButton(
                    icon: Icon(_hide ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                    onPressed: () => setState(() => _hide = !_hide))),
                validator: (v) => (v == null || v.length < 6) ? 'Min 6 characters' : null),
              Align(alignment: Alignment.centerRight,
                child: TextButton(onPressed: () {},
                  child: const Text('Forgot Password?', style: TextStyle(color: AppColors.primary)))),
              const SizedBox(height: 120),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                onPressed: () {
                  if (_form.currentState!.validate()) {
                    Navigator.pushReplacementNamed(context, '/home');
                  }
                },
                child: const Text('Sign In')),
              const SizedBox(height: 12),
              Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Text("Don't have an account? ", style: TextStyle(fontSize: 12)),
                GestureDetector(onTap: () => Navigator.pushNamed(context, '/register'),
                  child: const Text('Register', style: TextStyle(fontSize: 12, color: AppColors.primary))),
              ])),
            ]),
          ),
        ),
      ),
    );
  }
}
