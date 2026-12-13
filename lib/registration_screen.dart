
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState
    extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  String _name = '';
  String _email = '';
  String _phone = '';
  String? _major;

  bool _hidePassword = true;
  bool _autoValidate = false;
  double _experience = 3;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    _formKey.currentState!.save();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration successful!'),
      ),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Registration Summary'),
        content: Text(
          'Name: $_name\n'
          'Email: $_email\n'
          'Phone: $_phone\n'
          'Major: $_major\n'
          'Password: Hidden\n'
          'Experience: ${_experience.round()}/5\n'
          'Terms: Accepted',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _reset() {
    _formKey.currentState!.reset();
    _emailController.clear();

    setState(() {
      _name = '';
      _email = '';
      _phone = '';
      _major = null;
      _hidePassword = true;
      _autoValidate = false;
      _experience = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),
              child: Form(
                key: _formKey,
                autovalidateMode: _autoValidate
                    ? AutovalidateMode.onUserInteraction
                    : AutovalidateMode.disabled,
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Create Account',
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 20),

                    // Full name
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.trim().length < 3) {
                          return 'Enter at least 3 characters';
                        }
                        return null;
                      },
                      onSaved: (value) =>
                          _name = value!.trim(),
                    ),
                    const SizedBox(height: 16),

                    // Email
                    TextFormField(
                      controller: _emailController,
                      keyboardType:
                          TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email),
                      ),
                      validator: (value) {
                        final pattern = RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        );
                        if (value == null ||
                            !pattern.hasMatch(value.trim())) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                      onSaved: (value) =>
                          _email = value!.trim(),
                    ),

                    // Gesture interaction
                    GestureDetector(
                      onLongPress: () =>
                          _emailController.clear(),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          'Long press here to clear email',
                          style: textTheme.bodySmall,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Password
                    TextFormField(
                      obscureText: _hidePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _hidePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _hidePassword = !_hidePassword;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.length < 8) {
                          return 'Use at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Phone
                    TextFormField(
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your phone number';
                        }
                        return null;
                      },
                      onSaved: (value) => _phone = value!,
                    ),
                    const SizedBox(height: 16),

                    // Major
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Major',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Computer Science',
                          child: Text('Computer Science'),
                        ),
                        DropdownMenuItem(
                          value: 'Cybersecurity',
                          child: Text('Cybersecurity'),
                        ),
                        DropdownMenuItem(
                          value: 'Engineering',
                          child: Text('Engineering'),
                        ),
                        DropdownMenuItem(
                          value: 'Other',
                          child: Text('Other'),
                        ),
                      ],
                      onChanged: (value) {},
                      validator: (value) {
                        if (value == null) {
                          return 'Select your major';
                        }
                        return null;
                      },
                      onSaved: (value) => _major = value,
                    ),
                    const SizedBox(height: 20),

                    // Experience slider
                    Text(
                      'Experience Level: ${_experience.round()}/5',
                      style: textTheme.titleMedium,
                    ),
                    Slider(
                      value: _experience,
                      min: 1,
                      max: 5,
                      divisions: 4,
                      label: _experience.round().toString(),
                      onChanged: (value) {
                        setState(() {
                          _experience = value;
                        });
                      },
                    ),

                    // Terms and conditions
                    FormField<bool>(
                      initialValue: false,
                      validator: (value) {
                        if (value != true) {
                          return 'You must accept the terms';
                        }
                        return null;
                      },
                      builder: (field) {
                        return CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'I accept the terms and conditions',
                          ),
                          value: field.value ?? false,
                          onChanged: field.didChange,
                          subtitle: field.hasError
                              ? Text(
                                  field.errorText!,
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme.error,
                                  ),
                                )
                              : null,
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // Submit button
                    FilledButton(
                      onPressed: _submit,
                      child: const Text('Submit'),
                    ),
                    const SizedBox(height: 10),

                    // Reset button
                    OutlinedButton(
                      onPressed: _reset,
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
