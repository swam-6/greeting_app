import 'package:flutter/material.dart';

class GreetingScreen extends StatefulWidget {
  const GreetingScreen({super.key});

  @override
  State<GreetingScreen> createState() => _GreetingScreenState();
}

class _GreetingScreenState extends State<GreetingScreen> {
  final TextEditingController _nameController = TextEditingController();

  String greetingMessage = '';
  int greetCount = 0;

  void greetUser() {
    String name = _nameController.text.trim();
    
    setState(() {
      greetCount++;
      
      if (name.isEmpty) {
        greetingMessage = 'Please enter your name!';
      } else {
        greetingMessage = 'Hello, $name! Welcome to Datafusing.';
      }
    });
  }

  void clearInput() {
    setState(() {
      _nameController.clear();
      greetingMessage = '';
      greetCount = 0;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      backgroundColor: Theme.of(context).secondaryHeaderColor,

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Color.fromARGB(255, 56, 64, 135),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                const Icon(
                  Icons.waving_hand_rounded,
                  size: 80,
                  color: Color.fromARGB(255, 56, 64, 135),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Welcome!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: Color.fromARGB(255, 56, 64, 135),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Enter your name to receive a greeting.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Color.fromARGB(255, 56, 64, 135),
                  ),
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: _nameController,

                  decoration: const InputDecoration(
                    labelText: 'Enter your name',

                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 56, 64, 135),
                      fontFamily: 'Poppins',
                    ),

                    hintText: 'Your name',
                    prefixIcon: Icon(
                      Icons.person_2_sharp,
                      color: Color.fromARGB(255, 56, 64, 135),
                    ),

                    hintStyle: TextStyle(
                      color: Color.fromARGB(255, 56, 64, 135),
                      fontFamily: 'Poppins',
                    ),

                    floatingLabelStyle: TextStyle(
                      color: Color.fromARGB(255, 56, 64, 135),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 56, 64, 135),
                        width: 2,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 56, 64, 135),
                        width: 2.5,
                      ),
                    ),
                  ),
                  onSubmitted: (_) => greetUser(),
                ),
          
                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: greetUser,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            56,
                            64,
                            135,
                          ),
                          foregroundColor: Colors.white,
                          shadowColor: Colors.black,
                        ),
                        child: const Text('Greet Me'),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: OutlinedButton(
                        onPressed: clearInput,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color.fromARGB(
                            255,
                            56,
                            64,
                            135,
                          ),
                          backgroundColor: Colors.white,
                          shadowColor: Colors.black,
                        ),
                        child: const Text('Clear'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Text(
                  greetingMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                    color: Color.fromARGB(255, 56, 64, 135),
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  'you have clicked greet me $greetCount ${greetCount == 1 ? 'time' : 'times'}',
                  style: const TextStyle(
                    color: const Color.fromARGB(255, 56, 64, 135),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
             
                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 56, 64, 135),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Back to Main Menu'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
