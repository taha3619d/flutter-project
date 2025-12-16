import 'package:flutter/material.dart';
import 'input_field.dart';
import 'profile_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;

  void _register() {
    setState(() {
      _nameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmError = null;

      if (_nameCtrl.text.trim().isEmpty) {
        _nameError = 'Name required';
      }
      if (_emailCtrl.text.trim().isEmpty) {
        _emailError = 'Email required';
      } else if (!_emailCtrl.text.contains('@')) {
        _emailError = 'Enter valid email';
      }
      if (_passwordCtrl.text.isEmpty) {
        _passwordError = 'Password required';
      } else if (_passwordCtrl.text.length < 6) {
        _passwordError = 'Min 6 characters';
      }
      if (_confirmCtrl.text.isEmpty) {
        _confirmError = 'Confirm your password';
      } else if (_confirmCtrl.text != _passwordCtrl.text) {
        _confirmError = 'Passwords do not match';
      }
    });

    if (_nameError == null &&
        _emailError == null &&
        _passwordError == null &&
        _confirmError == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully')),
      );
      // Go straight to Profile page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfilePage()),
      );
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: SizedBox(
          width: 320,
          child: Card(
            color: const Color(0xFFE3F2FD),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Create account',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      const SizedBox(height: 16),
                      InputField(
                        controller: _nameCtrl,
                        keyboardType: TextInputType.name,
                        label: 'Name',
                        hint: 'Enter your name',
                        icon: Icons.person,
                        errorText: _nameError,
                      ),
                      const SizedBox(height: 12),
                      InputField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        label: 'Email',
                        hint: 'Enter your email',
                        icon: Icons.email,
                        errorText: _emailError,
                      ),
                      const SizedBox(height: 12),
                      InputField(
                        controller: _passwordCtrl,
                        keyboardType: TextInputType.visiblePassword,
                        label: 'Password',
                        hint: 'Enter a password',
                        icon: Icons.lock,
                        errorText: _passwordError,
                      ),
                      const SizedBox(height: 12),
                      InputField(
                        controller: _confirmCtrl,
                        keyboardType: TextInputType.visiblePassword,
                        label: 'Confirm password',
                        hint: 'Re-enter your password',
                        icon: Icons.lock_outline,
                        errorText: _confirmError,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(45),
                        ),
                        child: const Text('Register'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
