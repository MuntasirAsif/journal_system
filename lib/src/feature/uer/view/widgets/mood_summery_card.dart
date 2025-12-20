import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MoodSummaryCard extends StatelessWidget {
  const MoodSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _MoodItem(emoji: '😊', label: 'Happy', count: 12),
          _MoodItem(emoji: '😐', label: 'Neutral', count: 8),
          _MoodItem(emoji: '😴', label: 'Tired', count: 5),
          _MoodItem(emoji: '😢', label: 'Sad', count: 2),
        ],
      ),
    );
  }
}

class _MoodItem extends StatelessWidget {
  final String emoji;
  final String label;
  final int count;

  const _MoodItem({required this.emoji, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          emoji,
          style: TextStyle(fontSize: 32.sp),
        ),
        8.verticalSpace,
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withAlpha(200),
          ),
        ),
        4.verticalSpace,
        Text(
          '$count',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

