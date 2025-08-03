import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/journal_api.dart';
import '../services/chat_service.dart';
import '../widgets/glassmorphism_widgets.dart';
import '../widgets/chat_screen.dart';
import '../theme/app_theme.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({Key? key}) : super(key: key);

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  String calendarView = 'Weekly';
  final Set<String> selectedFilters = {};
  List<JournalRecord> records = [];
  bool isLoading = true;
  String? errorMessage;

  final List<String> filters = [
    'Physical',
    'Emotional',
    'Medicines',
    'Reports',
    'General'
  ];

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final fetchedRecords = await JournalApi.getAllRecords();
      setState(() {
        records = fetchedRecords;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  List<JournalRecord> get filteredRecords {
    if (selectedFilters.isEmpty) return records;

    return records.where((record) {
      final recordType = record.type.toLowerCase();
      return selectedFilters.any((filter) =>
          recordType.contains(filter.toLowerCase()) ||
          filter.toLowerCase() == 'general' && recordType == 'general');
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Consumer<ChatService>(
        builder: (context, chatService, child) {
          return FloatingActionButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ChatScreen(),
                ),
              );
            },
            backgroundColor:
                isDarkMode ? AppTheme.primaryDark : AppTheme.primaryLight,
            child: const Icon(
              CupertinoIcons.chat_bubble_2_fill,
              color: Colors.white,
            ),
          );
        },
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: true,
            pinned: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Journal',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: IconButton(
                  onPressed: _loadRecords,
                  icon: Icon(
                    CupertinoIcons.refresh,
                    color: isDarkMode
                        ? AppTheme.textPrimaryDark
                        : AppTheme.textPrimaryLight,
                  ),
                ),
              ),
            ],
          ),

          // Content
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),

                // Calendar Toggle
                AnimatedGlassmorphicCard(
                  margin: const EdgeInsets.only(bottom: 24),
                  child: _CalendarToggle(
                    current: calendarView,
                    onChanged: (value) => setState(() => calendarView = value),
                  ),
                ),

                // Filter Chips
                if (filters.isNotEmpty) ...[
                  Text(
                    'Filter by Type',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.25,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: filters.length,
                      itemBuilder: (context, index) {
                        final filter = filters[index];
                        final isSelected = selectedFilters.contains(filter);
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedFilters.remove(filter);
                                } else {
                                  selectedFilters.add(filter);
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? (isDarkMode
                                        ? AppTheme.primaryDark
                                        : AppTheme.primaryLight)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.transparent
                                      : (isDarkMode
                                          ? AppTheme.glassBorderDark
                                          : AppTheme.glassBorderLight),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                filter,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: isSelected
                                      ? Colors.white
                                      : (isDarkMode
                                          ? AppTheme.textSecondaryDark
                                          : AppTheme.textSecondaryLight),
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Records Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Journal Entries',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.25,
                      ),
                    ),
                    Text(
                      '${filteredRecords.length} entries',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDarkMode
                            ? AppTheme.textSecondaryDark
                            : AppTheme.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Loading State
                if (isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CircularProgressIndicator(),
                    ),
                  ),

                // Error State
                if (errorMessage != null)
                  AnimatedGlassmorphicCard(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Icon(
                            CupertinoIcons.exclamationmark_triangle,
                            color: Colors.orange,
                            size: 32,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Failed to load records',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            errorMessage!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDarkMode
                                  ? AppTheme.textSecondaryDark
                                  : AppTheme.textSecondaryLight,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _loadRecords,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Records List
                if (!isLoading && errorMessage == null) ...[
                  if (filteredRecords.isEmpty)
                    AnimatedGlassmorphicCard(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          children: [
                            Icon(
                              CupertinoIcons.doc_text,
                              size: 48,
                              color: isDarkMode
                                  ? AppTheme.textSecondaryDark
                                  : AppTheme.textSecondaryLight,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No entries found',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              selectedFilters.isEmpty
                                  ? 'Start adding journal entries to see them here'
                                  : 'No entries match the selected filters',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isDarkMode
                                    ? AppTheme.textSecondaryDark
                                    : AppTheme.textSecondaryLight,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...filteredRecords.map(
                      (record) => AnimatedGlassmorphicCard(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: _JournalEntryCard(record: record),
                      ),
                    ),
                ],

                const SizedBox(height: 100), // Bottom padding
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarToggle extends StatelessWidget {
  final String current;
  final ValueChanged<String> onChanged;

  const _CalendarToggle({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: ['Weekly', 'Monthly'].map((view) {
          final isSelected = view == current;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(view),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDarkMode
                          ? AppTheme.primaryDark
                          : AppTheme.primaryLight)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  view,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: isSelected
                        ? Colors.white
                        : (isDarkMode
                            ? AppTheme.textSecondaryDark
                            : AppTheme.textSecondaryLight),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _JournalEntryCard extends StatelessWidget {
  final JournalRecord record;

  const _JournalEntryCard({required this.record});

  IconData _getIcon(String type) {
    switch (type.toLowerCase()) {
      case 'physical':
        return CupertinoIcons.heart_fill;
      case 'emotional':
        return CupertinoIcons.smiley;
      case 'medicines':
        return CupertinoIcons.heart;
      case 'reports':
        return CupertinoIcons.doc_text;
      default:
        return CupertinoIcons.text_bubble;
    }
  }

  Color _getColor(String type) {
    switch (type.toLowerCase()) {
      case 'physical':
        return const Color(0xFFEF4444); // Red
      case 'emotional':
        return const Color(0xFFEC4899); // Pink
      case 'medicines':
        return const Color(0xFF10B981); // Green
      case 'reports':
        return const Color(0xFF3B82F6); // Blue
      default:
        return const Color(0xFF6B7280); // Gray
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final icon = _getIcon(record.type);
    final color = _getColor(record.type);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.type.toUpperCase(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                    Text(
                      _formatDate(record.date),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                CupertinoIcons.chevron_right,
                size: 16,
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.5),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            record.condition,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          if (record.remarks != null && record.remarks!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              record.remarks!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
