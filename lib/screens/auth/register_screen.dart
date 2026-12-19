import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../utils/validators.dart';
import '../../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final _formKey = GlobalKey<FormState>();

  // Input controllers
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Password visibility
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Loading state
  bool _isLoading = false;

  // Authentication service
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  // Register button action
  Future<void> _register() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await _authService.register(
        username: _usernameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account created successfully!'),
        ),
      );

    } on FirebaseAuthException catch (error) {

      if (!mounted) return;

      String message = 'Registration failed. Please try again.';

      if (error.code == 'email-already-in-use') {
        message = 'This email is already registered.';
      } else if (error.code == 'weak-password') {
        message = 'Password is too weak.';
      } else if (error.code == 'invalid-email') {
        message = 'Invalid email address.';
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

                          Text(
                            'Create Account',
                            style: Theme.of(context)
                                .textTheme.headlineLarge,
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Join DevPet and start your journey!',
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 30),

                          // Username
                          TextFormField(
                            controller: _usernameController,

                            textInputAction: TextInputAction.next,

                            decoration: const InputDecoration(
                              labelText: 'Username',
                              prefixIcon: Icon(Icons.person_outline),
                            ),

                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return 'Please enter your username';
                              }

                              if (value.trim().length < 3) {
                                return 'Username must be at least 3 characters';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 18),

                          // Email
                          TextFormField(
                            controller: _emailController,

                            keyboardType:
                                TextInputType.emailAddress,

                            textInputAction: TextInputAction.next,

                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),

                            validator: AppValidators.validateEmail,
                          ),

                          const SizedBox(height: 18),

                          // Password
                          TextFormField(
                            controller: _passwordController,

                            obscureText: !_isPasswordVisible,

                            textInputAction: TextInputAction.next,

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

                          const SizedBox(height: 18),

                          // Confirm Password
                          TextFormField(
                            controller: _confirmPasswordController,

                            obscureText:
                                !_isConfirmPasswordVisible,

                            textInputAction: TextInputAction.done,

                            decoration: InputDecoration(
                              labelText: 'Confirm Password',

                              prefixIcon: const Icon(
                                Icons.lock_outline,
                              ),

                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _isConfirmPasswordVisible =
                                        !_isConfirmPasswordVisible;
                                  });
                                },

                                icon: Icon(
                                  _isConfirmPasswordVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please confirm your password';
                              }

                              if (value != _passwordController.text) {
                                return 'Passwords do not match';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 28),

                          // Register button
                          SizedBox(
                            width: double.infinity,

                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _register,

                              child: _isLoading
                                  ? const CircularProgressIndicator()
                                  : const Text('Create Account'),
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