
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CompletedScreen extends StatelessWidget {
  const CompletedScreen({super.key});

  static const completedTasks = [
    {
      'title': 'Morning Exercise',
      'subtitle': 'Health • 07:00 AM',
      'color': AppTheme.lime,
      'icon': Icons.fitness_center_rounded,
    },
    {
      'title': 'Read 10 Pages',
      'subtitle': 'Study • 09:30 AM',
      'color': AppTheme.yellow,
      'icon': Icons.menu_book_rounded,
    },
    {
      'title': 'Buy Groceries',
      'subtitle': 'Shopping • 11:00 AM',
      'color': AppTheme.peach,
      'icon': Icons.shopping_bag_rounded,
    },
    {
      'title': 'Complete Project',
      'subtitle': 'Work • 02:00 PM',
      'color': Color(0xFFC9C0F5),
      'icon': Icons.laptop_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        title: const Text(
          'Completed Tasks',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: AppTheme.brown,
          ),
        ),
        backgroundColor: AppTheme.cream,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.brown),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 3D Girl Achievement Banner
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.asset(
                'assets/images/completed_girl.png',
                width: double.infinity,
                height: 210,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 210,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppTheme.lime,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.emoji_events_rounded,
                          size: 65,
                          color: Color(0xFFB77A28),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'You did it!',
                          style: TextStyle(
                            color: AppTheme.brown,
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'Every little step counts!',
                          style: TextStyle(color: AppTheme.brown),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // Achievement Heading
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Your Achievements',
                    style: TextStyle(
                      color: AppTheme.brown,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.lime,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '4 Done ✓',
                    style: TextStyle(
                      color: AppTheme.brown,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Completed Task Cards
            ...completedTasks.map((task) {
              final Color cardColor = task['color'] as Color;
              final IconData taskIcon = task['icon'] as IconData;

              return Container(
                margin: const EdgeInsets.only(bottom: 13),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.brown.withValues(alpha: 0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Icon(
                        taskIcon,
                        color: AppTheme.brown,
                        size: 25,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task['title'] as String,
                            style: const TextStyle(
                              color: AppTheme.brown,
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            task['subtitle'] as String,
                            style: TextStyle(
                              color: AppTheme.brown.withValues(alpha: 0.65),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppTheme.green,
                      size: 25,
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
