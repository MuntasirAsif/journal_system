import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class JournalEntryCard extends StatelessWidget {
  final String title;
  final String content;
  final DateTime date;
  final String mood;
  final String? userName; // for admin view
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const JournalEntryCard({
    super.key,
    required this.title,
    required this.content,
    required this.date,
    required this.mood,
    this.userName,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final moodData = _moodConfig(mood);

    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .06),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Mood Icon
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: moodData.color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    moodData.icon,
                    color: moodData.color,
                    size: 22.sp,
                  ),
                ),

                SizedBox(width: 12.w),

                /// Title & Date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        DateFormat('MMM dd, yyyy').format(date),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                /// Delete (Admin / Owner)
                if (onDelete != null)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    color: Colors.redAccent,
                    onPressed: onDelete,
                  ),
              ],
            ),

            SizedBox(height: 12.h),

            /// Content Preview
            Text(
              content,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey.shade800),
            ),

            SizedBox(height: 12.h),

            /// Footer
            Row(
              children: [
                /// Mood Chip
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: moodData.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    mood.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: moodData.color,
                    ),
                  ),
                ),

                const Spacer(),

                /// User name (Admin)
                if (userName != null)
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 16),
                      SizedBox(width: 4.w),
                      Text(
                        userName!,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: Colors.grey),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class _MoodConfig {
  final IconData icon;
  final Color color;

  const _MoodConfig(this.icon, this.color);
}

_MoodConfig _moodConfig(String mood) {
  switch (mood.toLowerCase()) {
    case 'happy':
      return const _MoodConfig(Icons.sentiment_satisfied, Colors.amber);
    case 'sad':
      return const _MoodConfig(Icons.sentiment_dissatisfied, Colors.blueGrey);
    case 'excited':
      return const _MoodConfig(Icons.celebration, Colors.deepOrange);
    case 'tired':
      return const _MoodConfig(Icons.bedtime_outlined, Colors.brown);
    default:
      return const _MoodConfig(Icons.sentiment_neutral, Colors.grey);
  }
}
