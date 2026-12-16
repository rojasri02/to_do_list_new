
import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../services/task_storage.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TaskModel> tasks = [];
  bool isLoading = true;

  String selectedCategory = 'All';
  String selectedTaskView = 'Today';

  bool get isDark => AppTheme.isDark(context);

  Color get screenBg =>
      isDark ? AppTheme.darkBackground : AppTheme.cream;

  Color get cardBg =>
      isDark ? AppTheme.darkCard : Colors.white;

  Color get textColor =>
      isDark ? AppTheme.darkText : AppTheme.brown;

  Color get secondaryText =>
      isDark ? AppTheme.darkSecondaryText : AppTheme.brown.withValues(alpha: 0.65);

  Color get accentColor =>
      isDark ? AppTheme.darkPurple : AppTheme.green;

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Study',
      'icon': Icons.menu_book_rounded,
      'color': const Color(0xFFDCC9FA),
    },
    {
      'name': 'Work',
      'icon': Icons.work_rounded,
      'color': const Color(0xFFFFD6B8),
    },
    {
      'name': 'Personal',
      'icon': Icons.favorite_rounded,
      'color': const Color(0xFFF7C9D5),
    },
    {
      'name': 'Fitness',
      'icon': Icons.fitness_center_rounded,
      'color': const Color(0xFFCDE8B9),
    },
    {
      'name': 'General',
      'icon': Icons.grid_view_rounded,
      'color': const Color(0xFFFFE7A8),
    },
  ];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    try {
      final loadedTasks = await TaskStorage.loadTasks();

      await NotificationService.scheduleAllTasks(loadedTasks);

      if (!mounted) return;

      setState(() {
        tasks = loadedTasks;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading tasks: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> saveTasks() async {
    await TaskStorage.saveTasks(tasks);
  }

  String formatDate(dynamic value) {
    if (value is DateTime) {
      return '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
    }

    if (value is String) {
      return value;
    }

    return DateTime.now().toIso8601String().split('T').first;
  }

  String formatTime(dynamic value) {
    if (value is TimeOfDay) {
      final hour = value.hourOfPeriod == 0 ? 12 : value.hourOfPeriod;
      final minute = value.minute.toString().padLeft(2, '0');
      final period = value.period == DayPeriod.am ? 'AM' : 'PM';

      return '$hour:$minute $period';
    }

    if (value is String) {
      return value;
    }

    return '';
  }

  // ADD TASK + NOTIFICATION
  Future<void> addTask() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTaskScreen(),
      ),
    );

    if (result == null) return;

    final newTask = TaskModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: result['title']?.toString() ?? '',
      description: result['description']?.toString() ?? '',
      date: formatDate(result['date']),
      time: formatTime(result['time']),
      priority: result['priority']?.toString() ?? 'Medium',
      category: result['category']?.toString() ?? 'General',
    );

    setState(() {
      tasks.add(newTask);
    });

    await saveTasks();
    await NotificationService.scheduleTask(newTask);
  }

  // EDIT TASK + UPDATE NOTIFICATION
  Future<void> editTask(int index) async {
    final oldTask = tasks[index];

    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => AddTaskScreen(task: oldTask),
      ),
    );

    if (result == null || !mounted) return;

    final updatedTask = oldTask.copyWith(
      title: result['title']?.toString() ?? oldTask.title,
      description:
      result['description']?.toString() ?? oldTask.description,
      date: result.containsKey('date')
          ? formatDate(result['date'])
          : oldTask.date,
      time: result.containsKey('time')
          ? formatTime(result['time'])
          : oldTask.time,
      priority: result['priority']?.toString() ?? oldTask.priority,
      category: result['category']?.toString() ?? oldTask.category,
    );

    setState(() {
      tasks[index] = updatedTask;
    });

    await saveTasks();
    await NotificationService.scheduleTask(updatedTask);
  }

  // COMPLETE / UNCOMPLETE TASK + UPDATE NOTIFICATION
  Future<void> toggleTask(int index) async {
    final updatedTask = tasks[index].copyWith(
      isCompleted: !tasks[index].isCompleted,
    );

    setState(() {
      tasks[index] = updatedTask;
    });

    await saveTasks();
    await NotificationService.scheduleTask(updatedTask);
  }

  // DELETE TASK + CANCEL NOTIFICATION
  Future<void> deleteTask(int index) async {
    final deletedTask = tasks[index];

    setState(() {
      tasks.removeAt(index);
    });

    await saveTasks();
    await NotificationService.cancelTask(deletedTask.id);
  }

  bool isToday(TaskModel task) {
    final parsedDate = DateTime.tryParse(task.date);

    if (parsedDate != null) {
      final now = DateTime.now();

      return parsedDate.year == now.year &&
          parsedDate.month == now.month &&
          parsedDate.day == now.day;
    }

    try {
      final parts = task.date.split('/');

      if (parts.length != 3) return false;

      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final now = DateTime.now();

      return day == now.day &&
          month == now.month &&
          year == now.year;
    } catch (_) {
      return false;
    }
  }

  List<TaskModel> get filteredTasks {
    return tasks.where((task) {
      final categoryMatch = selectedCategory == 'All' ||
          task.category == selectedCategory;

      final dateMatch =
          selectedTaskView == 'All' || isToday(task);

      return categoryMatch && dateMatch;
    }).toList();
  }

  int get completedCount =>
      tasks.where((task) => task.isCompleted).length;

  double get progress {
    if (tasks.isEmpty) return 0;
    return completedCount / tasks.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBg,
      body: SafeArea(
        child: isLoading
            ? Center(
          child: CircularProgressIndicator(
            color: accentColor,
          ),
        )
            : RefreshIndicator(
          onRefresh: loadTasks,
          color: accentColor,
          backgroundColor: cardBg,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildHeader(),
                const SizedBox(height: 22),
                buildWelcome(),
                const SizedBox(height: 22),
                buildProgressCard(),
                const SizedBox(height: 28),
                buildSectionTitle(
                  'My Categories',
                  'Choose your focus',
                ),
                const SizedBox(height: 14),
                buildCategories(),
                const SizedBox(height: 28),
                buildTaskHeader(),
                const SizedBox(height: 14),
                buildTaskFilters(),
                const SizedBox(height: 16),
                buildTaskList(),
                const SizedBox(height: 24),
                buildMotivationCard(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addTask,
        backgroundColor:
        isDark ? AppTheme.darkAccent : AppTheme.lime,
        foregroundColor:
        isDark ? AppTheme.darkBackground : AppTheme.brown,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Task',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MY DAILY PLANNER',
              style: TextStyle(
                color: secondaryText,
                fontSize: 11,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'DailyDoo',
              style: TextStyle(
                color: textColor,
                fontSize: 23,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: isDark ? AppTheme.darkCard : AppTheme.peach,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.calendar_month_rounded,
            color: isDark ? AppTheme.darkPurple : AppTheme.brown,
            size: 24,
          ),
        ),
      ],
    );
  }

  Widget buildWelcome() {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello! 👋',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Make today productive.\nOne task at a time!',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: secondaryText,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppTheme.darkSurface
                      : AppTheme.lime.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Let's get started ✨",
                  style: TextStyle(
                    color: textColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 4,
          child: Container(
            height: 175,
            decoration: BoxDecoration(
              color: isDark
                  ? AppTheme.darkCard
                  : AppTheme.peach.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(25),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/images/home_girl.png',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.person_rounded,
                  size: 75,
                  color: isDark ? AppTheme.darkPurple : AppTheme.brown,
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? const [
            Color(0xFF55436F),
            Color(0xFF403653),
          ]
              : const [
            Color(0xFFDDF0B8),
            Color(0xFFBFE18C),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: isDark ? 0.18 : 0.05,
            ),
            blurRadius: 15,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Progress',
                  style: TextStyle(
                    color: isDark ? AppTheme.darkText : AppTheme.brown,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  '$completedCount of ${tasks.length} tasks completed',
                  style: TextStyle(
                    color: isDark
                        ? AppTheme.darkSecondaryText
                        : AppTheme.brown.withValues(alpha: 0.75),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 13),
                Text(
                  tasks.isEmpty
                      ? 'Add your first task!'
                      : completedCount == tasks.length
                      ? 'Amazing! All done 🎉'
                      : 'Keep going! You can do it.',
                  style: TextStyle(
                    color: isDark ? AppTheme.darkText : AppTheme.brown,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          SizedBox(
            height: 90,
            width: 90,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 85,
                  width: 85,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 9,
                    backgroundColor:
                    Colors.white.withValues(alpha: 0.25),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isDark ? AppTheme.darkPurple : AppTheme.brown,
                    ),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text(
                  '${(progress * 100).round()}%',
                  style: TextStyle(
                    color: isDark ? AppTheme.darkText : AppTheme.brown,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w900,
            color: textColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: secondaryText,
          ),
        ),
      ],
    );
  }

  Widget buildCategories() {
    return SizedBox(
      height: 112,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          buildCategoryCard(
            name: 'All',
            icon: Icons.grid_view_rounded,
            color: const Color(0xFFFFE7A8),
          ),
          ...categories.map(
                (category) => buildCategoryCard(
              name: category['name'] as String,
              icon: category['icon'] as IconData,
              color: category['color'] as Color,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategoryCard({
    required String name,
    required IconData icon,
    required Color color,
  }) {
    final selected = selectedCategory == name;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = name;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 92,
        margin: const EdgeInsets.only(right: 11),
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: selected ? color : cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? (isDark ? AppTheme.darkPurple : AppTheme.brown)
                : Colors.transparent,
            width: selected ? 1.5 : 0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: isDark ? 0.12 : 0.04,
              ),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: AppTheme.brown,
              size: 27,
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                color: AppTheme.brown,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTaskHeader() {
    return Row(
      children: [
        Expanded(
          child: Text(
            'My Tasks',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: textColor,
            ),
          ),
        ),
        Text(
          '${filteredTasks.length} tasks',
          style: TextStyle(
            color: secondaryText,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget buildTaskFilters() {
    return Row(
      children: [
        buildFilterButton('Today'),
        const SizedBox(width: 10),
        buildFilterButton('All'),
      ],
    );
  }

  Widget buildFilterButton(String label) {
    final selected = selectedTaskView == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTaskView = label;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected
              ? (isDark ? AppTheme.darkAccent : AppTheme.brown)
              : cardBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? (isDark ? AppTheme.darkBackground : Colors.white)
                : textColor,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget buildTaskList() {
    if (filteredTasks.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: 30,
          horizontal: 20,
        ),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Icon(
              Icons.task_alt_rounded,
              size: 48,
              color: accentColor,
            ),
            const SizedBox(height: 12),
            Text(
              'No tasks here!',
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Add a task and start your day.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: secondaryText,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: addTask,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Create Task'),
              style: TextButton.styleFrom(
                foregroundColor: accentColor,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: filteredTasks.map((task) {
        final index = tasks.indexOf(task);
        return buildTaskCard(task, index);
      }).toList(),
    );
  }

  Widget buildTaskCard(TaskModel task, int index) {
    Color priorityColor;

    switch (task.priority.toLowerCase()) {
      case 'high':
        priorityColor = const Color(0xFFFFB8A9);
        break;
      case 'low':
        priorityColor = const Color(0xFFBFE5AD);
        break;
      default:
        priorityColor = const Color(0xFFFFE5A6);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: isDark ? 0.16 : 0.035,
            ),
            blurRadius: 9,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => toggleTask(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 27,
              width: 27,
              decoration: BoxDecoration(
                color: task.isCompleted ? accentColor : cardBg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: accentColor,
                  width: 2,
                ),
              ),
              child: task.isCompleted
                  ? Icon(
                Icons.check_rounded,
                color: isDark
                    ? AppTheme.darkBackground
                    : Colors.white,
                size: 19,
              )
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => editTask(index),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  if (task.description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      task.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: secondaryText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 7,
                    runSpacing: 5,
                    children: [
                      taskTag(
                        task.category,
                        const Color(0xFFE6D9FA),
                      ),
                      taskTag(task.priority, priorityColor),
                      taskTag(
                        '${task.date} • ${task.time}',
                        const Color(0xFFFFEBD9),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert_rounded,
              color: isDark ? AppTheme.darkPurple : AppTheme.brown,
            ),
            onSelected: (value) {
              if (value == 'edit') {
                editTask(index);
              } else if (value == 'delete') {
                deleteTask(index);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit_rounded, size: 18),
                    SizedBox(width: 9),
                    Text('Edit'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: Colors.red,
                    ),
                    SizedBox(width: 9),
                    Text('Delete'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget taskTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppTheme.brown,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildMotivationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.peach,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(
            Icons.emoji_events_rounded,
            color: isDark ? AppTheme.darkPurple : AppTheme.brown,
            size: 42,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Small steps, big achievements!',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Every completed task brings you closer to your goals.',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
