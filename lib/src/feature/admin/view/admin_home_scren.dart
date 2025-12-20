import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:journal_system/src/feature/admin/view/widgets/status_card.dart';
import 'package:provider/provider.dart';

import '../../authentication/view_model/auth_provider.dart';
import '../../uer/view/widgets/journal_entry_card.dart';
import '../data/all_journal.dart';
import 'widgets/mood_bar_chart_widget.dart';
class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
      // Mock admin dashboard data
  final int totalUsers = 48;
  final int totalJournals = 312;

  final Map<String, int> moodCounts = {
    'happy': 142,
    'neutral': 88,
    'tired': 42,
    'excited': 28,
    'sad': 12,
  };


    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Admin Dashboard',
          style: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onBackground,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: colorScheme.primary),
            onPressed: () => auth.logout(context),
          ),
          16.horizontalSpace,
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.verticalSpace,

              // Stats Overview
              Text(
                'Platform Overview',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),

              16.verticalSpace,

              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Total Users',
                      value: '$totalUsers',
                      icon: Icons.people_outline,
                      color: colorScheme.primary,
                    ),
                  ),
                  16.horizontalSpace,
                  Expanded(
                    child: StatCard(
                      title: 'Total Journals',
                      value: '$totalJournals',
                      icon: Icons.menu_book_outlined,
                      color: colorScheme.secondary,
                    ),
                  ),
                ],
              ),

              30.verticalSpace,

              // Mood Distribution Chart
              Text(
                'Mood Distribution',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),

              16.verticalSpace,

              Container(
                height: 200.h,
                padding: EdgeInsets.all(16.w),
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
                child: MoodBarChart(moodCounts: moodCounts),
              ),

              30.verticalSpace,

              // All Journals Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Journal Entries',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onBackground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Navigate to User Management Screen (future)
                    },
                    child: Text(
                      'Manage Users',
                      style: TextStyle(color: colorScheme.primary),
                    ),
                  ),
                ],
              ),

              16.verticalSpace,

              // Global Journal List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allJournals.length,
                itemBuilder: (context, index) {
                  final entry = allJournals[index];
                  return JournalEntryCard(
                    title: entry['title'],
                    content: entry['content'],
                    date: entry['date'],
                    mood: entry['mood'],
                    userName: entry['userName'],
                    onTap: () {
                      // Navigate to detail (same as user, or admin version)
                    },
                    onDelete: () {
                      // Show confirmation dialog then delete
                      _showDeleteDialog(context, entry['title']);
                    },
                  );
                },
              ),

              60.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Journal?'),
        content: Text('Are you sure you want to delete "$title"? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Journal deleted')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}




