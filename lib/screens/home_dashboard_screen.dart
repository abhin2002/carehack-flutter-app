import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import '../services/journal_api.dart';
import '../widgets/glassmorphism_widgets.dart';
import '../theme/app_theme.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return CustomScrollView(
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
              'Welcome back',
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
              child: CircleAvatar(
                radius: 20,
                backgroundColor:
                    isDarkMode ? AppTheme.primaryDark : AppTheme.primaryLight,
                child: Icon(
                  CupertinoIcons.person_fill,
                  color: Colors.white,
                  size: 20,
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

              // Daily Summary Card
              AnimatedGlassmorphicCard(
                margin: const EdgeInsets.only(bottom: 24),
                child: _DailySummaryCard(),
              ),

              // Quick Actions Section
              Text(
                'Quick Actions',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.25,
                ),
              ),
              const SizedBox(height: 16),

              // Quick Actions Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _QuickActionCard(
                    icon: CupertinoIcons.text_bubble_fill,
                    title: 'Text Entry',
                    subtitle: 'Write about your day',
                    color: isDarkMode
                        ? AppTheme.primaryDark
                        : AppTheme.primaryLight,
                    onTap: () => _showTextEntryDialog(context),
                  ),
                  _QuickActionCard(
                    icon: CupertinoIcons.camera_fill,
                    title: 'Photo Entry',
                    subtitle: 'Add a photo to your journal',
                    color: isDarkMode
                        ? AppTheme.secondaryDark
                        : AppTheme.secondaryLight,
                    onTap: () => _handlePhotoEntry(context),
                  ),
                  _QuickActionCard(
                    icon: CupertinoIcons.mic_fill,
                    title: 'Audio Entry',
                    subtitle: 'Record your thoughts',
                    color:
                        isDarkMode ? AppTheme.accentDark : AppTheme.accentLight,
                    onTap: () => _handleAudioEntry(context),
                  ),
                  _QuickActionCard(
                    icon: CupertinoIcons.heart_fill,
                    title: 'Mood Check',
                    subtitle: 'Track your emotional state',
                    color: const Color(0xFFEC4899),
                    onTap: () => _handleMoodCheck(context),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Today's Reminders Section
              Text(
                'Today\'s Reminders',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.25,
                ),
              ),
              const SizedBox(height: 16),

              // Reminders List
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _ReminderCard(
                      title: '💊 Pills',
                      subtitle: 'Take your medication',
                      time: '9:00 AM',
                      color: const Color(0xFFEC4899),
                    ),
                    _ReminderCard(
                      title: '💧 Water',
                      subtitle: 'Stay hydrated',
                      time: '10:00 AM',
                      color: const Color(0xFF06B6D4),
                    ),
                    _ReminderCard(
                      title: '📅 Appointment',
                      subtitle: 'Doctor visit',
                      time: '2:00 PM',
                      color: const Color(0xFF10B981),
                    ),
                    _ReminderCard(
                      title: '🧘 Exercise',
                      subtitle: 'Light stretching',
                      time: '6:00 PM',
                      color: const Color(0xFFF59E0B),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 100), // Bottom padding for FAB
            ]),
          ),
        ),
      ],
    );
  }

  static Future<void> _showTextEntryDialog(BuildContext context) async {
    final textController = TextEditingController();
    final shouldSave = await showDialog<bool>(
      context: context,
      builder: (context) => GlassmorphicCard(
        child: AlertDialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'New Journal Entry',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          content: GlassmorphicTextField(
            controller: textController,
            hintText: 'How are you feeling today?',
            maxLines: 5,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final text = textController.text.trim();
                if (text.isEmpty) return;
                Navigator.pop(context, true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (shouldSave == true) {
      await _saveJournalText(context, textController.text.trim());
    }
  }

  static Future<void> _handlePhotoEntry(BuildContext context) async {
    final picker = ImagePicker();
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (dialogContext) => GlassmorphicCard(
        child: AlertDialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'Select Image Source',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          content: const Text('Choose how to add your photo entry.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, ImageSource.camera),
              child: const Text('Camera'),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, ImageSource.gallery),
              child: const Text('Gallery'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, null),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      final pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        try {
          await JournalApi.storeJournalImage(filePath: pickedFile.path);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Journal image saved!')),
            );
          }
        } catch (e) {
          if (context.mounted) {
            String errorMsg = 'Failed to save image.';
            if (e is Exception && e.toString().contains(':')) {
              errorMsg = e.toString().split(':').skip(1).join(':').trim();
            }
            await showDialog(
              context: context,
              builder: (dialogContext) => GlassmorphicCard(
                child: AlertDialog(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: const Text('Error'),
                  content: Text(errorMsg),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            );
          }
        }
      }
    }
  }

  static Future<void> _handleAudioEntry(BuildContext context) async {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Audio recording feature coming soon!')),
      );
    }
  }

  static Future<void> _handleMoodCheck(BuildContext context) async {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mood tracking feature coming soon!')),
      );
    }
  }

  static Future<void> _saveJournalText(
      BuildContext context, String text) async {
    try {
      await JournalApi.storeJournalText(
        text: text,
        inputDate: DateTime.now().toIso8601String().substring(0, 10),
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Journal entry saved!')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        await showDialog(
          context: context,
          builder: (context) => GlassmorphicCard(
            child: AlertDialog(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: const Text('Error'),
              content: Text('Failed to save: $e'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          ),
        );
      }
    }
  }
}

class _DailySummaryCard extends StatelessWidget {
  const _DailySummaryCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Today\'s Summary',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: -0.25,
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _SummaryItem(
              icon: CupertinoIcons.smiley,
              label: 'Mood',
              value: '😊',
              color: const Color(0xFF10B981),
            ),
            _SummaryItem(
              icon: CupertinoIcons.heart_fill,
              label: 'Health',
              value: 'Good',
              color: const Color(0xFFEF4444),
            ),
            _SummaryItem(
              icon: CupertinoIcons.heart,
              label: 'Meds',
              value: 'Taken',
              color: const Color(0xFF6366F1),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: GlassmorphicCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            const SizedBox(height: 12),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final Color color;

  const _ReminderCard({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: GlassmorphicCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    title.split(' ')[0],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                const Spacer(),
                Text(
                  time,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title.split(' ').skip(1).join(' '),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
