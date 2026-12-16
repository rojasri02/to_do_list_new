
import 'package:flutter/material.dart';

class DarkHomeScreen extends StatelessWidget {
  const DarkHomeScreen({super.key});

  static const Color background = Color(0xFF252A20);
  static const Color card = Color(0xFF363D2E);
  static const Color lime = Color(0xFFC5E86C);
  static const Color yellow = Color(0xFFFFDF78);
  static const Color textColor = Color(0xFFFFF9E9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good Evening! 🌙',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Keep moving forward!',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.nightlight_round,
                      color: yellow,
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  color: lime,
                  borderRadius: BorderRadius.circular(27),
                  boxShadow: [
                    BoxShadow(
                      color: lime.withValues(alpha: 0.18),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Progress',
                      style: TextStyle(
                        color: Color(0xFF51452F),
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '3 of 5 tasks completed',
                      style: TextStyle(color: Color(0xFF51452F)),
                    ),
                    SizedBox(height: 15),
                    ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      child: LinearProgressIndicator(
                        value: 0.6,
                        minHeight: 12,
                        backgroundColor: Colors.white,
                        color: Color(0xFF719B3F),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Tonight’s Tasks',
                style: TextStyle(
                  color: textColor,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 17),

              _taskCard('Finish homework', '08:00 PM', lime),
              _taskCard('Prepare tomorrow', '09:00 PM', yellow),
              _taskCard('Read a book', '09:30 PM', card),

              const SizedBox(height: 22),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.bedtime_rounded,
                      size: 45,
                      color: yellow,
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        'Stay focused. Tomorrow is another opportunity!',
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _taskCard(String title, String time, Color color) {
    final bool darkCard = color == card;

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.radio_button_unchecked_rounded,
            color: darkCard ? lime : const Color(0xFF51452F),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: darkCard ? textColor : const Color(0xFF51452F),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(
              color: darkCard ? textColor : const Color(0xFF51452F),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
