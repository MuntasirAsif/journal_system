import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../model/mood_config.dart';


class JournalDetailScreen extends StatelessWidget {
  final String title;
  final String content;
  final DateTime date;
  final String mood;

  const JournalDetailScreen({
    super.key,
    required this.title,
    required this.content,
    required this.date,
    required this.mood,
  });

  MoodConfig _moodConfig(String mood) {
    switch (mood.toLowerCase()) {
      case 'happy':
        return const MoodConfig(Icons.sentiment_satisfied, Colors.amber);
      case 'sad':
        return const MoodConfig(Icons.sentiment_dissatisfied, Colors.blueGrey);
      case 'excited':
        return const MoodConfig(Icons.celebration, Colors.deepOrange);
      case 'tired':
        return const MoodConfig(Icons.bedtime_outlined, Colors.brown);
      default:
        return const MoodConfig(Icons.sentiment_neutral, Colors.grey);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final moodData = _moodConfig(mood);

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.onBackground),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.edit_outlined, color: colorScheme.primary),
            onPressed: () {
             },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () {
            },
          ),
          16.horizontalSpace,
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.verticalSpace,

              // Mood Icon & Label Header
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: moodData.color.withValues(alpha: .15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      moodData.icon,
                      color: moodData.color,
                      size: 40.sp,
                    ),
                  ),
                  20.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mood.toUpperCase(),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: moodData.color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      4.verticalSpace,
                      Text(
                        DateFormat('MMMM dd, yyyy').format(date),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withAlpha(200),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              40.verticalSpace,

              // Title
              Text(
                title,
                style: theme.textTheme.displaySmall?.copyWith(
                  color: colorScheme.onBackground,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),

              24.verticalSpace,

              // Full Content
              Text(
                content,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface,
                  height: 1.7,
                  letterSpacing: 0.2,
                ),
              ),

              60.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}

