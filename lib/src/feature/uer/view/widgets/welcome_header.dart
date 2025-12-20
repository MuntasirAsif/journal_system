// Welcome Header Widget
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class WelcomeHeader extends StatelessWidget {
  final String userName;

  const WelcomeHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, $userName 👋',
          style: theme.textTheme.displaySmall?.copyWith(
            color: colorScheme.onBackground,
            fontWeight: FontWeight.bold,
          ),
        ),
        8.verticalSpace,
        Text(
          'How are you feeling today?',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurface.withAlpha(200),
          ),
        ),
        20.verticalSpace,
        Center(
          child: Lottie.asset(
            'assets/lottie/journal_welcome.json',
            height: 180.h,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}

