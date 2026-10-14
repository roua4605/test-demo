import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          // =========================
          // HEADER
          // =========================
          Container(
            height: 100,
            width: double.infinity,

            color: Colors.deepPurple,

            padding: const EdgeInsets.only(
              bottom: 15,
              left: 20,
              right: 20,
            ),

            alignment: Alignment.bottomLeft,

            child: const Text(
              'Notes App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // =========================
          // CONTENT
          // =========================
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  const Icon(
                    Icons.note_alt,
                    size: 80,
                    color: Colors.deepPurple,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Welcome to Notes App',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),

                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Keep your ideas, lists, and reminders in one place',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                    ),

                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // =========================
                  // GO TO NOTES
                  // =========================
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/notes',
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,

                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 35,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: const Text(
                      'Go to Notes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}