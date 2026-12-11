import 'package:flutter/material.dart';
import 'package:greeting_app/controllers/greeting_controller.dart';
import 'package:get/get.dart';

class GreetingScreen extends StatelessWidget {
  const GreetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GreetingController controller = Get.put(GreetingController());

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
                  controller: controller.nameController,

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
                  onSubmitted: (_) => controller.greetUser(),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: controller.greetUser,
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
                        onPressed: controller.clearInput,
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

                Obx(
                  () => Text(
                    controller.greetingMessage.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                      color: Color.fromARGB(255, 56, 64, 135),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                Obx(
                  () => Text(
                    'you have clicked greet me ${controller.greetCount.value} '
                    '${controller.greetCount.value == 1 ? 'time' : 'times'}',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 56, 64, 135),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    Get.back();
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
