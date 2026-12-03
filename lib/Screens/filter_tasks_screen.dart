import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taskflow/model/task_model.dart';
import 'package:taskflow/theme/app_colors.dart';

class TaskFilterOptions {
  final String status; // 'All', 'Pending', 'In Progress', 'Done'
  final String? priority; // 'High', 'Medium', 'Low'
  final String? category; // 'Work', 'Study', 'Personal', 'Health'
  final String? dueDateFilter; // 'Today', 'Tomorrow', 'This Week', 'Overdue'
  final String sortBy; // 'Due Earliest', 'Recent', 'Priority'

  const TaskFilterOptions({
    this.status = 'All',
    this.priority,
    this.category,
    this.dueDateFilter,
    this.sortBy = 'Recent',
  });

  int get activeCount {
    int count = 0;
    if (status != 'All') count++;
    if (priority != null) count++;
    if (category != null) count++;
    if (dueDateFilter != null) count++;
    return count;
  }

  TaskFilterOptions copyWith({
    String? status,
    String? priority,
    bool clearPriority = false,
    String? category,
    bool clearCategory = false,
    String? dueDateFilter,
    bool clearDueDate = false,
    String? sortBy,
  }) {
    return TaskFilterOptions(
      status: status ?? this.status,
      priority: clearPriority ? null : (priority ?? this.priority),
      category: clearCategory ? null : (category ?? this.category),
      dueDateFilter:
          clearDueDate ? null : (dueDateFilter ?? this.dueDateFilter),
      sortBy: sortBy ?? this.sortBy,
    );
  }

  List<Task> apply(List<Task> tasks) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final tomorrowStart = todayStart.add(const Duration(days: 1));
    final weekEnd = todayStart.add(const Duration(days: 7));

    final filtered = tasks.where((task) {
      // Status filter
      if (status == 'Done' && !task.isComplete) return false;
      if ((status == 'Pending' || status == 'In Progress') && task.isComplete) {
        return false;
      }

      // Priority filter
      if (priority != null && task.priority != priority) return false;

      // Category filter
      if (category != null && task.category != category) return false;

      // Due Date filter
      if (dueDateFilter != null) {
        if (task.dueDate == null) return false;
        final d = DateTime(
          task.dueDate!.year,
          task.dueDate!.month,
          task.dueDate!.day,
        );
        switch (dueDateFilter) {
          case 'Today':
            if (d != todayStart) return false;
            break;
          case 'Tomorrow':
            if (d != tomorrowStart) return false;
            break;
          case 'This Week':
            if (d.isBefore(todayStart) || d.isAfter(weekEnd)) return false;
            break;
          case 'Overdue':
            if (!d.isBefore(todayStart) || task.isComplete) return false;
            break;
        }
      }

      return true;
    }).toList();

    // Sort
    int priorityRank(String p) {
      if (p == 'High') return 0;
      if (p == 'Medium') return 1;
      return 2;
    }

    if (sortBy == 'Due Earliest') {
      filtered.sort((a, b) {
        if (a.dueDate == null && b.dueDate == null) return 0;
        if (a.dueDate == null) return 1;
        if (b.dueDate == null) return -1;
        return a.dueDate!.compareTo(b.dueDate!);
      });
    } else if (sortBy == 'Priority') {
      filtered.sort(
        (a, b) => priorityRank(a.priority).compareTo(priorityRank(b.priority)),
      );
    } else {
      filtered.sort((a, b) {
        if (a.createdAt == null && b.createdAt == null) return 0;
        if (a.createdAt == null) return 1;
        if (b.createdAt == null) return -1;
        return b.createdAt!.compareTo(a.createdAt!);
      });
    }

    return filtered;
  }
}

class FilterTasksScreen extends StatefulWidget {
  final TaskFilterOptions initialOptions;
  final List<Task> allTasks;

  const FilterTasksScreen({
    super.key,
    required this.initialOptions,
    required this.allTasks,
  });

  @override
  State<FilterTasksScreen> createState() => _FilterTasksScreenState();
}

class _FilterTasksScreenState extends State<FilterTasksScreen> {
  late TaskFilterOptions _options;

  static const List<String> _statuses = [
    'All',
    'Pending',
    'In Progress',
    'Done',
  ];

  static const List<Map<String, dynamic>> _priorities = [
    {'label': 'High', 'color': Color(0xFFEF4444)},
    {'label': 'Medium', 'color': AppColors.primary},
    {'label': 'Low', 'color': Color(0xFF94A3B8)},
  ];

  static const List<Map<String, dynamic>> _categories = [
    {'label': 'Work', 'icon': Icons.work_outline_rounded},
    {'label': 'Study', 'icon': Icons.menu_book_rounded},
    {'label': 'Personal', 'icon': Icons.person_outline_rounded},
    {'label': 'Health', 'icon': Icons.favorite_border_rounded},
  ];

  static const List<String> _dueDates = [
    'Today',
    'Tomorrow',
    'This Week',
    'Overdue',
  ];

  static const List<String> _sortOptions = [
    'Due Earliest',
    'Recent',
    'Priority',
  ];

  @override
  void initState() {
    super.initState();
    _options = widget.initialOptions;
  }

  void _resetAll() {
    setState(() => _options = const TaskFilterOptions());
  }

  @override
  Widget build(BuildContext context) {
    final matchingCount = _options.apply(widget.allTasks).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        surfaceTintColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: AppColors.textPrimary,
          ),
        ),
        title: Text(
          'Filter Tasks',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _resetAll,
            child: Text(
              'Reset All',
              style: GoogleFonts.inter(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Active Filters Live Summary Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F0FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.tune_rounded,
                            color: AppColors.primaryDark,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_options.activeCount} ${_options.activeCount == 1 ? 'filter' : 'filters'} active',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Matching tasks update in real time',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F0FF),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFE5DFFE)),
                          ),
                          child: Text(
                            '$matchingCount ${matchingCount == 1 ? 'task' : 'tasks'}',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // STATUS
                  _buildSectionLabel('STATUS'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _statuses.map((status) {
                      final isSelected = _options.status == status;
                      return _buildPillChip(
                        label: status,
                        isSelected: isSelected,
                        onTap: () => setState(
                          () => _options = _options.copyWith(status: status),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),

                  // PRIORITY
                  _buildSectionLabel('PRIORITY'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _priorities.map((item) {
                      final label = item['label'] as String;
                      final dotColor = item['color'] as Color;
                      final isSelected = _options.priority == label;
                      return _buildPillChip(
                        label: label,
                        isSelected: isSelected,
                        leading: Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: dotColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        onTap: () => setState(() {
                          _options = isSelected
                              ? _options.copyWith(clearPriority: true)
                              : _options.copyWith(priority: label);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),

                  // CATEGORY
                  _buildSectionLabel('CATEGORY'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((item) {
                      final label = item['label'] as String;
                      final icon = item['icon'] as IconData;
                      final isSelected = _options.category == label;
                      return _buildPillChip(
                        label: label,
                        isSelected: isSelected,
                        leading: Icon(
                          icon,
                          size: 15,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textSecondary,
                        ),
                        onTap: () => setState(() {
                          _options = isSelected
                              ? _options.copyWith(clearCategory: true)
                              : _options.copyWith(category: label);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),

                  // DUE DATE
                  _buildSectionLabel('DUE DATE'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _dueDates.map((due) {
                      final isSelected = _options.dueDateFilter == due;
                      return _buildPillChip(
                        label: due,
                        isSelected: isSelected,
                        onTap: () => setState(() {
                          _options = isSelected
                              ? _options.copyWith(clearDueDate: true)
                              : _options.copyWith(dueDateFilter: due);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),

                  // SORT BY
                  _buildSectionLabel('SORT BY'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDF0F5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: _sortOptions.map((sort) {
                        final isSelected = _options.sortBy == sort;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(
                              () => _options = _options.copyWith(sortBy: sort),
                            ),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.04),
                                          blurRadius: 6,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                sort,
                                style: GoogleFonts.inter(
                                  fontSize: 12.5,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? AppColors.primaryDark
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Action Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  SizedBox(
                    width: 105,
                    height: 48,
                    child: TextButton(
                      onPressed: _resetAll,
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFFF3F4F8),
                        foregroundColor: AppColors.textPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Clear',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pop(_options),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: Text(
                          'Apply Filters ($matchingCount)',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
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

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildPillChip({
    required String label,
    required bool isSelected,
    Widget? leading,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryDark : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? AppColors.primaryDark : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[
              leading,
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
