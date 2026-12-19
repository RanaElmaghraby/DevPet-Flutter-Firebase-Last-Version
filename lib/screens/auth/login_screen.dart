import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

import '../../utils/validators.dart';
import '../../services/auth_service.dart';
import '../../services/preferences_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Form key
  final _formKey = GlobalKey<FormState>();

  // Input controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Authentication service
  final AuthService _authService = AuthService();

  // Password visibility
  bool _isPasswordVisible = false;

  // Loading state
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadEmail();
  }

  // Load saved email
  Future<void> _loadEmail() async {
    try {
      final email = await PreferencesService.getEmail();

      if (!mounted) return;

      if (_emailController.text.isEmpty) {
        _emailController.text = email;
      }
    } catch (e) {
      debugPrint('Unable to load email: $e');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Login button action
  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final email = _emailController.text.trim();

      await _authService.login(
        email: email,
        password: _passwordController.text,
      );

      // Save email using Shared Preferences
      try {
        await PreferencesService.saveEmail(email);
      } catch (e) {
        debugPrint('Unable to save email: $e');
      }

      if (!mounted) return;

      context.go('/dashboard');

    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      String message = 'Login failed. Please try again.';

      if (error.code == 'user-not-found' ||
          error.code == 'invalid-credential') {
        message = 'Account not found or incorrect credentials.';
      } else if (error.code == 'wrong-password') {
        message = 'Incorrect password.';
      } else if (error.code == 'invalid-email') {
        message = 'Invalid email address.';
      } else if (error.code == 'user-disabled') {
        message = 'This account has been disabled.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );

    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong.'),
        ),
      );

    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),

                child: Center(
                  child: Container(
                    width: double.infinity,

                    constraints: const BoxConstraints(
                      maxWidth: 450,
                    ),

                    padding: const EdgeInsets.all(24),

                    child: Form(
                      key: _formKey,

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          // Page title
                          Text(
                            'Welcome Back',
                            style: Theme.of(context)
                                .textTheme.headlineLarge,
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Login to continue your journey',
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 35),

                          // Email field
                          TextFormField(
                            controller: _emailController,

                            keyboardType: TextInputType.emailAddress,

                            textInputAction: TextInputAction.next,

                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),

                            validator: AppValidators.validateEmail,
                          ),

                          const SizedBox(height: 20),

                          // Password field
                          TextFormField(
                            controller: _passwordController,

                            obscureText: !_isPasswordVisible,

                            textInputAction: TextInputAction.done,

                            decoration: InputDecoration(
                              labelText: 'Password',

                              prefixIcon: const Icon(
                                Icons.lock_outline,
                              ),

                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible =
                                        !_isPasswordVisible;
                                  });
                                },

                                icon: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                            ),

                            validator: AppValidators.validatePassword,
                          ),

                          const SizedBox(height: 30),

                          // Login button
                          SizedBox(
                            width: double.infinity,

                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _login,

                              child: _isLoading
                                  ? const CircularProgressIndicator()
                                  : const Text('Login'),
                            ),
                          ),

                          const SizedBox(height: 15),

                          // Navigate to Register
                          TextButton(
                            onPressed: () {
                              context.go('/register');
                            },

                            child: const Text(
                              "Don't have an account? Register",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}