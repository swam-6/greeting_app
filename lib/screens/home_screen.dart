import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color _primary = Color.fromARGB(255, 56, 64, 135);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).secondaryHeaderColor,
      appBar: AppBar(
        title: const Text(
          ' ',
          style: TextStyle(fontFamily: 'Poppins', color: Colors.white),
        ),
        backgroundColor: Theme.of(context).secondaryHeaderColor,
        iconTheme: const IconThemeData(color: _primary),
      ),

      drawer: Align(
        alignment: Alignment.topLeft,
        heightFactor: 10,
        child: SizedBox(
          width: 220,
          height: 330,
          child: Drawer(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: Colors.grey, width: 2),
            ),
            shadowColor: Colors.black,
            child: ListView(
              padding: EdgeInsets.symmetric(),
              children: [
                DrawerHeader(
                  decoration: const BoxDecoration(color: _primary),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.dashboard_rounded,
                        size: 35,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Greeting App',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                ),

                ListTile(
                  leading: const Icon(Icons.waving_hand, color: _primary),
                  title: const Text('Greeting Screen'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/greeting');
                  },
                ),

                ListTile(
                  leading: const Icon(Icons.badge_rounded, color: _primary),
                  title: const Text('Details Screen'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/details');
                  },
                ),

                ListTile(
                  leading: const Icon(Icons.person_outline, color: _primary),
                  title: const Text('Profile Screen'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                      context,
                      '/profile',
                      arguments: {
                        'name': 'Guest',
                        'email': 'guest@example.com',
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: _primary, width: 2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.dashboard_rounded, size: 80, color: _primary),

                const SizedBox(height: 20),

                const Text(
                  'Welcome to Greeting App',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                    color: _primary,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Choose a screen to continue.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Poppins', color: _primary),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: 150,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/greeting');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                      shadowColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                    ),
                    child: const Text(
                      'Greeting Screen',
                      style: TextStyle(fontFamily: 'Poppins'),
                    ),
                  ),
                ),

                const SizedBox(height: 15, width: 15),

                SizedBox(
                  width: 150,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/details');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                      shadowColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                    ),
                    child: const Text(
                      'Details Screen',
                      style: TextStyle(fontFamily: 'Poppins'),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: 150,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/profile',
                        arguments: {
                          'name': 'Guest',
                          'email': 'guest@example.com',
                        },
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                      shadowColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                    ),
                    child: const Text(
                      'Profile Screen',
                      style: TextStyle(fontFamily: 'Poppins'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
