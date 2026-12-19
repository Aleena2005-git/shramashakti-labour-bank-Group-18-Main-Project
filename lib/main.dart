
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';
import 'screens/customer/customer_login.dart' show CustomerLogin;


const Color navyBlue = Color(0xFF102A43);
const Color lightBlue = Color(0xFFEAF1F8);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shramashakti',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: navyBlue,
          primary: navyBlue,
        ),
        useMaterial3: true,
      ),
      home: const CustomerRegistration(),
    );
  }
}

class CustomerRegistration extends StatefulWidget {
  const CustomerRegistration({super.key});

  @override
  State<CustomerRegistration> createState() =>
      _CustomerRegistrationState();
}

class _CustomerRegistrationState extends State<CustomerRegistration> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Widget buildField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: (value) {
      if (value == null || value.trim().isEmpty) {
      return '$label is required';
      }

      if (label == 'Email Address' &&
      !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
      return 'Enter a valid email address';
      }
      if (label == 'Phone Number' &&
      !RegExp(r'^[6-9][0-9]{9}$').hasMatch(value.trim())) {
      return 'Enter a valid 10-digit phone number';
      }
      if (label == 'Password' && value.length < 6) {
      return 'Password must contain at least 6 characters';
      }
      if (label == 'Confirm Password' &&
      value != confirmPasswordController.text) {
      return 'Passwords do not match';
      }

      return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: navyBlue),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: lightBlue.withValues(alpha: 0.35),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFD5E0EC)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: navyBlue, width: 1.5),
        ),
      ),
    );
  }


Future<void> registerCustomer() async {
  if (!formKey.currentState!.validate()) {
    return;
  }

  try {
    UserCredential userCredential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    await userCredential.user!.updateDisplayName(
      nameController.text.trim(),
    );
    // Save customer details in Cloud Firestore
User user = userCredential.user!;

await FirebaseFirestore.instance
    .collection('users')
    .doc(user.uid)
    .set({
  'uid': user.uid,
  'name': nameController.text.trim(),
  'email': emailController.text.trim(),
  'phone': phoneController.text.trim(),
  'address': addressController.text.trim(),
  'role': 'customer',
  'createdAt': FieldValue.serverTimestamp(),
});

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully in Firebase!'),
        backgroundColor: Colors.green,
      ),
    );
  } on FirebaseAuthException catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(e.message ?? 'Registration failed'),
        backgroundColor: Colors.red,
      ),
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Something went wrong: $e'),
        backgroundColor: Colors.red,
      ),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                color: Colors.white,
                elevation: 5,
                shadowColor: navyBlue.withValues(alpha: 0.12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                    const Icon(
                                    Icons.handshake_rounded,
                                    size: 55,
                                    color: navyBlue,
                                    ),
                      const SizedBox(height: 12),

                      const Text(
                        'SHRAMASHAKTI',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: navyBlue,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        'LABOUR BANK',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.blueGrey,
                          letterSpacing: 3,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 28),

                      const Text(
                        'Create Your Account',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: navyBlue,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Register to find skilled workers near you.',
                        style: TextStyle(color: Colors.blueGrey),
                      ),

                      const SizedBox(height: 25),

                      buildField(
                        label: 'Full Name',
                        icon: Icons.person_outline,
                        controller: nameController,
                      ),

                      const SizedBox(height: 16),

                      buildField(
                        label: 'Email Address',
                        icon: Icons.email_outlined,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 16),

                      buildField(
                        label: 'Phone Number',
                        icon: Icons.phone_outlined,
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 16),

                      buildField(
                        label: 'Address',
                        icon: Icons.location_on_outlined,
                        controller: addressController,
                      ),

                      const SizedBox(height: 16),

                      buildField(
                        label: 'Password',
                        icon: Icons.lock_outline,
                        controller: passwordController,
                        obscureText: hidePassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: navyBlue,
                          ),
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      buildField(
                        label: 'Confirm Password',
                        icon: Icons.lock_outline,
                        controller: confirmPasswordController,
                        obscureText: hideConfirmPassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            hideConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: navyBlue,
                          ),
                          onPressed: () {
                            setState(() {
                              hideConfirmPassword =
                                  !hideConfirmPassword;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: registerCustomer,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: navyBlue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'REGISTER',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'By registering, you agree to use Shramashakti responsibly.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                              ),
                      ),
                      const SizedBox(height: 15),

                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CustomerLogin(),
                            ),
                          );
                        },
                        child: const Text(
                          'Already have an account? Login',
                          style: TextStyle(
                            color: navyBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                            ],
                  ),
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
