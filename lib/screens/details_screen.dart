import 'package:flutter/material.dart';
import 'profile_screen.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  static const Color _primary = Color.fromARGB(255, 56, 64, 135);

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(
            name: nameController.text.trim(),
            email: emailController.text.trim(),
          ),
        ),
      );
    }
  }

  InputDecoration _fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _primary, fontFamily: 'Poppins'),
      floatingLabelStyle: const TextStyle(
        color: _primary,
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w500,
      ),
      prefixIcon: Icon(icon, color: _primary),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: _primary, width: 2),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: _primary, width: 2.5),
      ),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 2),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red, width: 2.5),
      ),
      errorStyle: const TextStyle(fontFamily: 'Poppins'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).secondaryHeaderColor,
      body: Center(
        
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: _primary, width: 2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.badge_rounded, size: 80, color: _primary),

                    const SizedBox(height: 20),

                    const Text(
                      'Enter your details',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                        color: _primary,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Fill in your name and email to see your profile.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: 'Poppins', color: _primary),
                    ),

                    const SizedBox(height: 25),

                    TextFormField(
                      controller: nameController,

                      decoration: InputDecoration(
                        labelText: 'Enter Name',

                        prefixIcon: Icon(
                          Icons.person_2_sharp,
                          size: 32, 
                          color: _primary,
                        ),

                        border: const OutlineInputBorder(),

                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: _primary, width: 2),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: _primary, width: 2.5),
                        ),
                      ),

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _fieldDecoration(
                        'Enter Email',
                        Icons.email_rounded,
                      ),
                      validator: (value) {
                        if (value == null ||
                            !RegExp(
                              r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                            ).hasMatch(value.trim())) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 25),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: submitForm,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primary,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.black,
                            ),
                            child: const Text(
                              'Submit',
                              style: TextStyle(fontFamily: 'Poppins'),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _primary,
                              backgroundColor: Colors.white,
                              shadowColor: Colors.black,
                            ),
                            child: const Text(
                              'Back',
                              style: TextStyle(fontFamily: 'Poppins'),
                            ),
                          ),
                        ),
                      ],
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
