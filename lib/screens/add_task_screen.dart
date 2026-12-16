
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/task_model.dart';
import '../services/category_storage.dart';

class AddTaskScreen extends StatefulWidget {
  final TaskModel? task;

  const AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final titleFocusNode = FocusNode();
  final titleFieldKey = GlobalKey();

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  String priority = 'Medium';
  String category = '';

  List<String> categories = [];
  bool categoriesLoading = true;

  @override
  void initState() {
    super.initState();

    _loadCategories();

    final task = widget.task;

    if (task != null) {
      titleController.text = task.title;
      descriptionController.text = task.description;
      selectedDate = DateTime.tryParse(task.date) ?? DateTime.now();
      priority = task.priority;

      _loadSavedTime(task.time);
    }
  }

  // LOAD DYNAMIC CATEGORIES
  Future<void> _loadCategories() async {
    final savedCategories = await CategoryStorage.loadCategories();

    if (!mounted) return;

    final names = savedCategories
        .map((item) => item['name'].toString())
        .toList();

    final oldCategory = widget.task?.category;

    if (oldCategory != null &&
        oldCategory.isNotEmpty &&
        !names.contains(oldCategory)) {
      names.add(oldCategory);
    }

    setState(() {
      categories = names;

      if (oldCategory != null && names.contains(oldCategory)) {
        category = oldCategory;
      } else if (names.isNotEmpty) {
        category = names.first;
      }

      categoriesLoading = false;
    });
  }

  void _loadSavedTime(String time) {
    try {
      final parts = time.trim().split(' ');
      final timeParts = parts[0].split(':');

      int hour = int.parse(timeParts[0]);
      final minute = int.parse(timeParts[1]);

      if (parts.length > 1) {
        if (parts[1].toUpperCase() == 'PM' && hour < 12) {
          hour += 12;
        } else if (parts[1].toUpperCase() == 'AM' && hour == 12) {
          hour = 0;
        }
      }

      selectedTime = TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      selectedTime = TimeOfDay.now();
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    titleFocusNode.dispose();
    super.dispose();
  }

  // PLAN YOUR DAY BUTTON
  Future<void> _startPlanning() async {
    final targetContext = titleFieldKey.currentContext;

    if (targetContext != null) {
      await Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.15,
      );
    }

    if (!mounted) return;

    titleFocusNode.requestFocus();
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.green,
              onPrimary: Colors.white,
              surface: AppTheme.cream,
              onSurface: AppTheme.brown,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.green,
              onPrimary: Colors.white,
              surface: AppTheme.cream,
              onSurface: AppTheme.brown,
            ),
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      setState(() => selectedTime = time);
    }
  }

  // SAVE TASK
  void saveTask() {
    if (titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a task title'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (category.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please choose a category'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final formattedDate =
        '${selectedDate.year}-'
        '${selectedDate.month.toString().padLeft(2, '0')}-'
        '${selectedDate.day.toString().padLeft(2, '0')}';

    final formattedTime = selectedTime.format(context);

    Navigator.pop(context, {
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'date': formattedDate,
      'time': formattedTime,
      'priority': priority,
      'category': category,
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.task != null;

    return Scaffold(
      backgroundColor: AppTheme.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TOP BAR
              Row(
                children: [
                  _topIconButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    isEditing ? 'Edit Task' : 'New Task',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.brown,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.auto_awesome_rounded,
                    color: AppTheme.green,
                    size: 27,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // HERO BANNER
              Container(
                height: 205,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4CF),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFFF2C7A9),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        width: MediaQuery.of(context).size.width * 0.52,
                        child: Image.asset(
                          'assets/images/add_task_banner.png',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(
                                Icons.image_not_supported_rounded,
                                size: 40,
                                color: AppTheme.brown,
                              ),
                            );
                          },
                        ),
                      ),

                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        width: MediaQuery.of(context).size.width * 0.53,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFFFE4CF),
                                Color(0xFFFFE4CF),
                                Color(0x00FFE4CF),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              stops: [0.0, 0.72, 1.0],
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        left: 17,
                        top: 0,
                        bottom: 0,
                        width: MediaQuery.of(context).size.width * 0.49,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Little steps,',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.brown,
                              ),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              'Big achievements!',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.brown,
                              ),
                            ),
                            const SizedBox(height: 17),

                            Material(
                              color: const Color(0xFF82B94A),
                              borderRadius: BorderRadius.circular(25),
                              child: InkWell(
                                onTap: _startPlanning,
                                borderRadius: BorderRadius.circular(25),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 13,
                                    vertical: 10,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Plan your day',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Icon(
                                        Icons.favorite_border_rounded,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ],
                                  ),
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

              const SizedBox(height: 25),

              // TASK DETAILS
              _sectionTitle(
                'Task Details',
                Icons.task_alt_rounded,
              ),

              const SizedBox(height: 13),

              Container(
                key: titleFieldKey,
                child: _inputCard(
                  height: 62,
                  child: TextField(
                    controller: titleController,
                    focusNode: titleFocusNode,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: _inputDecoration(
                      'What do you want to do?',
                      Icons.task_alt_rounded,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 13),

              _inputCard(
                height: 75,
                child: TextField(
                  controller: descriptionController,
                  maxLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _inputDecoration(
                    'Add a little description...',
                    Icons.notes_rounded,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // CATEGORY
              _sectionTitle(
                'Choose Category',
                Icons.grid_view_rounded,
              ),

              const SizedBox(height: 13),

              if (categoriesLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(
                      color: AppTheme.green,
                    ),
                  ),
                )
              else if (categories.isEmpty)
                const Text(
                  'No categories available. Please add a category first.',
                  style: TextStyle(
                    color: AppTheme.brown,
                    fontSize: 13,
                  ),
                )
              else
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((value) {
                      final selected = category == value;

                      return Padding(
                        padding: const EdgeInsets.only(right: 9),
                        child: _categoryChip(value, selected),
                      );
                    }).toList(),
                  ),
                ),

              const SizedBox(height: 25),

              // DATE AND TIME
              _sectionTitle(
                'Date & Time',
                Icons.calendar_month_rounded,
              ),

              const SizedBox(height: 13),

              Row(
                children: [
                  Expanded(
                    child: _dateTimeCard(
                      icon: Icons.calendar_month_rounded,
                      title: 'DATE',
                      value:
                      '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                      color: const Color(0xFFFFDCCB),
                      onTap: pickDate,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _dateTimeCard(
                      icon: Icons.access_time_rounded,
                      title: 'TIME',
                      value: selectedTime.format(context),
                      color: const Color(0xFFDCD0F5),
                      onTap: pickTime,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // PRIORITY
              _sectionTitle(
                'Task Priority',
                Icons.flag_rounded,
              ),

              const SizedBox(height: 13),

              Row(
                children: [
                  _priorityOption(
                    'Low',
                    const Color(0xFFB5D69A),
                  ),
                  const SizedBox(width: 10),
                  _priorityOption(
                    'Medium',
                    const Color(0xFFFFD58A),
                  ),
                  const SizedBox(width: 10),
                  _priorityOption(
                    'High',
                    const Color(0xFFFFB0A6),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: categoriesLoading ? null : saveTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF82B94A),
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shadowColor: AppTheme.green.withOpacity(0.25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 24,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isEditing ? 'Update My Task' : 'Save My Task',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Center(
                child: Text(
                  'One task at a time. You got this! ♡',
                  style: TextStyle(
                    color: AppTheme.brown,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // TOP ICON BUTTON
  Widget _topIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(
          icon,
          color: AppTheme.brown,
          size: 23,
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF82B94A),
          size: 25,
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppTheme.brown,
          ),
        ),
      ],
    );
  }

  // INPUT CARD
  Widget _inputCard({
    required Widget child,
    required double height,
  }) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: AppTheme.brown.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: child),
    );
  }

  // INPUT DECORATION
  InputDecoration _inputDecoration(
      String hint,
      IconData icon,
      ) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: AppTheme.brown.withOpacity(0.48),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      prefixIcon: Icon(
        icon,
        color: const Color(0xFF82B94A),
        size: 25,
      ),
      border: InputBorder.none,
    );
  }

  // CATEGORY CHIP
  Widget _categoryChip(String value, bool selected) {
    return ChoiceChip(
      label: Text(value),
      selected: selected,
      showCheckmark: false,
      avatar: Icon(
        _categoryIcon(value),
        size: 17,
        color: AppTheme.brown,
      ),
      backgroundColor: Colors.white,
      selectedColor: AppTheme.lime,
      labelStyle: const TextStyle(
        color: AppTheme.brown,
        fontWeight: FontWeight.w700,
        fontSize: 13,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: selected
              ? AppTheme.green
              : const Color(0xFFEFE7DD),
        ),
      ),
      onSelected: (_) {
        setState(() => category = value);
      },
    );
  }

  // CATEGORY ICON
  IconData _categoryIcon(String value) {
    switch (value.toLowerCase()) {
      case 'study':
        return Icons.menu_book_rounded;
      case 'work':
        return Icons.work_rounded;
      case 'personal':
        return Icons.favorite_rounded;
      case 'fitness':
      case 'health':
        return Icons.favorite_rounded;
      case 'shopping':
        return Icons.shopping_bag_rounded;
      case 'others':
      case 'general':
        return Icons.lightbulb_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }

  // DATE AND TIME CARD
  Widget _dateTimeCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 118,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppTheme.brown.withOpacity(0.06),
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: AppTheme.brown,
              size: 27,
            ),
            const SizedBox(height: 9),
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppTheme.brown.withOpacity(0.75),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppTheme.brown,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PRIORITY OPTION
  Widget _priorityOption(String value, Color color) {
    final selected = priority == value;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() => priority = value);
        },
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            color: selected ? color : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected
                  ? AppTheme.brown
                  : const Color(0xFFEFE7DD),
              width: selected ? 1.3 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.brown.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppTheme.brown,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
