import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../authentication/view_model/auth_provider.dart';
import '../data/dummy_entries.dart';
import 'journal_details_screen.dart';
import 'widgets/journal_entry_card.dart';
import 'widgets/mood_summery_card.dart';
import 'widgets/welcome_header.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'My Journal',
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

              // Welcome Section
              WelcomeHeader(userName: 'Alex'),
              30.verticalSpace,

              // Mood Summary Card (optional - update counts based on dummy data if you want)
              MoodSummaryCard(),

              30.verticalSpace,

              // Recent Entries Title
              Text(
                'Recent Entries',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),

              16.verticalSpace,

              // Journal Entries List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: dummyEntries.length,
                itemBuilder: (context, index) {
                  final entry = dummyEntries[index];
                  return JournalEntryCard(
                    title: entry['title'],
                    content: entry['content'],
                    date: entry['date'],
                    mood: entry['mood'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => JournalDetailScreen(
                            title: entry['title'],
                            content: entry['content'],
                            date: entry['date'],
                            mood: entry['mood'],
                          ),
                        ),
                      );
                    },
                    onDelete: () {
                      // Show confirmation dialog then delete (for owner)
                    },
                  );
                },
              ),

              60.verticalSpace, // Extra bottom space for FAB
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: colorScheme.primary,
        onPressed: () {
          // Navigate to AddJournalScreen
        },
        child: Icon(Icons.add, color: colorScheme.onPrimary, size: 28.sp),
      ),
    );
  }
}
