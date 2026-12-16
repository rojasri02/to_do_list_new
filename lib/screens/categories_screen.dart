
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/category_storage.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  static const String bannerImage =
      'assets/images/categories_banner.png';

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Map<String, dynamic>> categories = [];
  bool isLoading = true;

  final List<IconData> availableIcons = [
    Icons.person_rounded,
    Icons.work_rounded,
    Icons.menu_book_rounded,
    Icons.favorite_rounded,
    Icons.shopping_bag_rounded,
    Icons.lightbulb_rounded,
    Icons.fitness_center_rounded,
    Icons.sports_esports_rounded,
    Icons.home_rounded,
    Icons.restaurant_rounded,
    Icons.directions_car_rounded,
    Icons.flight_rounded,
    Icons.music_note_rounded,
    Icons.pets_rounded,
    Icons.school_rounded,
    Icons.star_rounded,
  ];

  final List<Color> availableColors = [
    AppTheme.peach,
    AppTheme.lime,
    AppTheme.yellow,
    const Color(0xFFF4B7B7),
    const Color(0xFFC9C0F5),
    const Color(0xFFAEDFD0),
    const Color(0xFFB8D8F0),
    const Color(0xFFE9C6F5),
  ];

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    final data = await CategoryStorage.loadCategories();

    if (!mounted) return;

    setState(() {
      categories = data;
      isLoading = false;
    });
  }

  Future<void> saveCategories() async {
    await CategoryStorage.saveCategories(categories);
  }

  IconData getIcon(int codePoint) {
    return availableIcons.firstWhere(
          (icon) => icon.codePoint == codePoint,
      orElse: () => Icons.category_rounded,
    );
  }

  Future<void> showCategoryDialog({int? editIndex}) async {
    final isEditing = editIndex != null;

    final oldCategory =
    isEditing ? categories[editIndex] : null;

    final nameController = TextEditingController(
      text: oldCategory?['name'] ?? '',
    );

    final subtitleController = TextEditingController(
      text: oldCategory?['subtitle'] ?? '',
    );

    int selectedIcon = oldCategory?['icon'] ??
        Icons.category_rounded.codePoint;

    Color selectedColor = Color(
      oldCategory?['color'] ?? availableColors[0].toARGB32(),
    );

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return AlertDialog(
              backgroundColor: AppTheme.cream,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              title: Text(
                isEditing ? 'Edit Category' : 'Create Category',
                style: const TextStyle(
                  color: AppTheme.brown,
                  fontWeight: FontWeight.w900,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Category Name',
                      style: TextStyle(
                        color: AppTheme.brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: nameController,
                      maxLength: 20,
                      decoration: InputDecoration(
                        hintText: 'Enter category name',
                        filled: true,
                        fillColor: Colors.white,
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Subtitle',
                      style: TextStyle(
                        color: AppTheme.brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: subtitleController,
                      maxLength: 35,
                      decoration: InputDecoration(
                        hintText: 'Example: My daily activities',
                        filled: true,
                        fillColor: Colors.white,
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Choose Icon',
                      style: TextStyle(
                        color: AppTheme.brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: availableIcons.map((icon) {
                        final selected =
                            selectedIcon == icon.codePoint;

                        return GestureDetector(
                          onTap: () {
                            dialogSetState(() {
                              selectedIcon = icon.codePoint;
                            });
                          },
                          child: Container(
                            width: 43,
                            height: 43,
                            decoration: BoxDecoration(
                              color: selected
                                  ? selectedColor
                                  : Colors.white,
                              borderRadius:
                              BorderRadius.circular(13),
                              border: Border.all(
                                color: selected
                                    ? AppTheme.brown
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              icon,
                              color: AppTheme.brown,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Choose Color',
                      style: TextStyle(
                        color: AppTheme.brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: availableColors.map((color) {
                        final selected =
                            selectedColor.toARGB32() ==
                                color.toARGB32();

                        return GestureDetector(
                          onTap: () {
                            dialogSetState(() {
                              selectedColor = color;
                            });
                          },
                          child: Container(
                            width: 35,
                            height: 35,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? AppTheme.brown
                                    : Colors.white,
                                width: selected ? 3 : 1,
                              ),
                            ),
                            child: selected
                                ? const Icon(
                              Icons.check_rounded,
                              size: 18,
                              color: AppTheme.brown,
                            )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: AppTheme.brown),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.lime,
                    foregroundColor: AppTheme.brown,
                  ),
                  onPressed: () async {
                    final name = nameController.text.trim();
                    final subtitle =
                    subtitleController.text.trim();

                    if (name.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a category name'),
                        ),
                      );
                      return;
                    }

                    final duplicate = categories.any((category) {
                      final sameName =
                          (category['name'] as String)
                              .toLowerCase() ==
                              name.toLowerCase();

                      if (!sameName) return false;

                      if (isEditing) {
                        return categories.indexOf(category) !=
                            editIndex;
                      }

                      return true;
                    });

                    if (duplicate) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Category already exists'),
                        ),
                      );
                      return;
                    }

                    final newCategory = {
                      'name': name,
                      'subtitle': subtitle.isEmpty
                          ? 'My custom category'
                          : subtitle,
                      'icon': selectedIcon,
                      'color': selectedColor.toARGB32(),
                    };

                    setState(() {
                      if (isEditing) {
                        categories[editIndex] = newCategory;
                      } else {
                        categories.add(newCategory);
                      }
                    });

                    await saveCategories();

                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext);
                    }
                  },
                  child: Text(isEditing ? 'Update' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );

    nameController.dispose();
    subtitleController.dispose();
  }

  Future<void> deleteCategory(int index) async {
    final name = categories[index]['name'];

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cream,
        title: const Text(
          'Delete Category?',
          style: TextStyle(
            color: AppTheme.brown,
            fontWeight: FontWeight.w900,
          ),
        ),
        content: Text('Do you want to delete "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        categories.removeAt(index);
      });

      await saveCategories();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cream,
      appBar: AppBar(
        backgroundColor: AppTheme.cream,
        elevation: 0,
        title: const Text(
          'My Categories',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: AppTheme.brown,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => showCategoryDialog(),
            icon: const Icon(
              Icons.add_circle_rounded,
              color: AppTheme.brown,
              size: 28,
            ),
            tooltip: 'Add Category',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Existing banner
            Container(
              width: double.infinity,
              height: 175,
              decoration: BoxDecoration(
                color: AppTheme.peach,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.brown.withValues(alpha: 0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  CategoriesScreen.bannerImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Text('Banner image not found'),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Explore Categories',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.brown,
                    ),
                  ),
                ),
                Text(
                  '${categories.length} Categories',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              'Choose or create your own category!',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.brown.withValues(alpha: 0.7),
              ),
            ),

            const SizedBox(height: 18),

            // Add Category Button
            GestureDetector(
              onTap: () => showCategoryDialog(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppTheme.green.withValues(alpha: 0.5),
                    width: 1.5,
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_rounded,
                      color: AppTheme.green,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Add New Category',
                      style: TextStyle(
                        color: AppTheme.brown,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 17,
                childAspectRatio: 0.92,
              ),
              itemBuilder: (context, index) {
                final item = categories[index];

                return _CategoryCard(
                  name: item['name'],
                  subtitle: item['subtitle'],
                  icon: getIcon(item['icon']),
                  color: Color(item['color']),
                  onEdit: () =>
                      showCategoryDialog(editIndex: index),
                  onDelete: () => deleteCategory(index),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CategoryCard({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(27),
        onTap: onEdit,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(color, Colors.white, 0.42)!,
                color,
                Color.lerp(color, Colors.white, 0.12)!,
              ],
            ),
            borderRadius: BorderRadius.circular(27),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.85),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.45),
                blurRadius: 13,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(27),
            child: Stack(
              children: [
                Positioned(
                  right: -24,
                  top: -24,
                  child: Container(
                    width: 105,
                    height: 105,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 55,
                  child: Icon(
                    icon,
                    size: 75,
                    color: Colors.white.withValues(alpha: 0.20),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.brown.withValues(alpha: 0.12),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              icon,
                              size: 30,
                              color: AppTheme.brown,
                            ),
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(
                              Icons.more_vert_rounded,
                              color: AppTheme.brown,
                            ),
                            onSelected: (value) {
                              if (value == 'edit') onEdit();
                              if (value == 'delete') onDelete();
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.brown,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.brown.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.82),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Text(
                              'Tap to edit',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.brown,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
