import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../theme/shramashakti_theme.dart';
import '../../widgets/animations/motion_widgets.dart';
import '../../widgets/auth_page_frame.dart';
import 'customer_home.dart';
import 'customer_login.dart';

class CustomerRegistration extends StatefulWidget {
  const CustomerRegistration({super.key});

  @override
  State<CustomerRegistration> createState() => _CustomerRegistrationState();
}

class _CustomerRegistrationState extends State<CustomerRegistration> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _hidePassword = true;
  bool _hideConfirm = true;
  bool _loading = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _email.text.trim(),
            password: _password.text,
          );
      final user = credential.user!;
      final name = _name.text.trim();
      await user.updateDisplayName(name);
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': name,
        'email': _email.text.trim(),
        'phone': _phone.text.trim(),
        'address': _address.text.trim(),
        'role': 'customer',
        'createdAt': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      Navigator.of(
        context,
      ).pushAndRemoveUntil(fadeSlideRoute(const CustomerHome()), (_) => false);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      final message = switch (error.code) {
        'email-already-in-use' => 'An account already exists for this email.',
        'invalid-email' => 'Enter a valid email address.',
        'weak-password' =>
          'Choose a stronger password (at least 6 characters).',
        'network-request-failed' =>
          'Check your internet connection and try again.',
        _ => error.message ?? 'Registration failed. Please try again.',
      };
      _showMessage(message, isError: true);
    } catch (_) {
      if (mounted) {
        _showMessage(
          'Your account could not be completed. Please try again.',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? const Color(0xFF9F3F46)
            : ShramashaktiColors.teal,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String? _required(String? value, String label) =>
      value == null || value.trim().isEmpty ? '$label is required.' : null;

  Widget _field({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    bool obscureText = false,
    Widget? suffixIcon,
  }) => TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    textInputAction: TextInputAction.next,
    obscureText: obscureText,
    validator: validator,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffixIcon,
    ),
  );

  @override
  Widget build(BuildContext context) => AuthPageFrame(
    title: 'Join Shramashakti',
    subtitle: 'Create your customer account and be part of a stronger local workforce.',
    icon: Icons.person_add_alt_1_rounded,
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedEntrance(
            delay: const Duration(milliseconds: 80),
            child: _field(
              label: 'Full name',
              icon: Icons.person_outline_rounded,
              controller: _name,
              validator: (value) => _required(value, 'Name'),
            ),
          ),
          const SizedBox(height: 13),
          AnimatedEntrance(
            delay: const Duration(milliseconds: 130),
            child: _field(
              label: 'Email address',
              icon: Icons.email_outlined,
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                final required = _required(value, 'Email');
                if (required != null) return required;
                return RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value!.trim())
                    ? null
                    : 'Enter a valid email address.';
              },
            ),
          ),
          const SizedBox(height: 13),
          AnimatedEntrance(
            delay: const Duration(milliseconds: 180),
            child: _field(
              label: 'Phone number',
              icon: Icons.phone_outlined,
              controller: _phone,
              keyboardType: TextInputType.phone,
              validator: (value) {
                final required = _required(value, 'Phone number');
                if (required != null) return required;
                return RegExp(r'^[6-9][0-9]{9}$').hasMatch(value!.trim())
                    ? null
                    : 'Enter a valid 10-digit phone number.';
              },
            ),
          ),
          const SizedBox(height: 13),
          AnimatedEntrance(
            delay: const Duration(milliseconds: 230),
            child: _field(
              label: 'Address',
              icon: Icons.location_on_outlined,
              controller: _address,
              validator: (value) => _required(value, 'Address'),
            ),
          ),
          const SizedBox(height: 13),
          AnimatedEntrance(
            delay: const Duration(milliseconds: 280),
            child: _field(
              label: 'Password',
              icon: Icons.lock_outline_rounded,
              controller: _password,
              obscureText: _hidePassword,
              validator: (value) {
                final required = _required(value, 'Password');
                if (required != null) return required;
                return value!.length < 6 ? 'Use at least 6 characters.' : null;
              },
              suffixIcon: IconButton(
                tooltip: _hidePassword ? 'Show password' : 'Hide password',
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: Icon(
                    _hidePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    key: ValueKey(_hidePassword),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 13),
          AnimatedEntrance(
            delay: const Duration(milliseconds: 330),
            child: _field(
              label: 'Confirm password',
              icon: Icons.lock_outline_rounded,
              controller: _confirm,
              obscureText: _hideConfirm,
              validator: (value) {
                final required = _required(value, 'Confirm password');
                if (required != null) return required;
                return value != _password.text
                    ? 'Passwords do not match.'
                    : null;
              },
              suffixIcon: IconButton(
                tooltip: _hideConfirm ? 'Show password' : 'Hide password',
                onPressed: () => setState(() => _hideConfirm = !_hideConfirm),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: Icon(
                    _hideConfirm
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    key: ValueKey(_hideConfirm),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          AnimatedPressButton(
            expand: true,
            onPressed: _loading ? null : _register,
            child: FilledButton(
              onPressed: _loading ? null : _register,
              style: FilledButton.styleFrom(
                backgroundColor: ShramashaktiColors.aqua,
                foregroundColor: ShramashaktiColors.deep,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _loading
                  ? const SizedBox.square(
                      dimension: 21,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: ShramashaktiColors.deep,
                      ),
                    )
                  : const Text(
                      'CREATE ACCOUNT',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        letterSpacing: .8,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () =>
                Navigator.of(context)
                    .pushReplacement(fadeSlideRoute(const CustomerLogin())),
            child: const Text('Already have an account? Log in'),
          ),
        ],
      ),
    ),
  );
}
