import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../theme/shramashakti_theme.dart';
import '../../widgets/animations/motion_widgets.dart';
import '../../widgets/auth_page_frame.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({this.initialEmail = '', super.key});
  final String initialEmail;

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _email = TextEditingController(
    text: widget.initialEmail,
  );
  bool _loading = false;
  String? _successMessage;
  String? _errorMessage;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _sendResetEmail() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _successMessage = null;
      _errorMessage = null;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _email.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _successMessage =
            'Reset instructions have been sent to ${_email.text.trim()}.';
      });
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = switch (error.code) {
          'invalid-email' => 'Enter a valid email address.',
          'user-not-found' => 'No account was found for that email.',
          'network-request-failed' =>
            'Check your internet connection and try again.',
          _ =>
            error.message ??
                'Unable to send the reset email. Please try again.',
        };
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => _errorMessage =
              'Unable to send the reset email. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthPageFrame(
    title: 'Reset your password',
    subtitle: 'Enter the email connected to your account and we’ll send you a reset link.',
    icon: Icons.mark_email_unread_outlined,
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedEntrance(
            child: TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.email],
              onFieldSubmitted: (_) => _loading ? null : _sendResetEmail(),
              decoration: const InputDecoration(
                labelText: 'Email address',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter your email.';
                }
                return RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())
                    ? null
                    : 'Enter a valid email address.';
              },
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            child: _successMessage != null || _errorMessage != null
                ? Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color:
                            (_errorMessage == null
                                    ? ShramashaktiColors.aqua
                                    : const Color(0xFFFF858B))
                                .withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Text(
                        _successMessage ?? _errorMessage!,
                        style: TextStyle(
                          color: _errorMessage == null
                              ? ShramashaktiColors.aqua
                              : const Color(0xFFFFA1A5),
                          height: 1.45,
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 20),
          AnimatedPressButton(
            expand: true,
            onPressed: _loading ? null : _sendResetEmail,
            child: FilledButton(
              onPressed: _loading ? null : _sendResetEmail,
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
                      'SEND RESET LINK',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        letterSpacing: .8,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.maybePop(context),
            child: const Text('Back to login'),
          ),
        ],
      ),
    ),
  );
}
