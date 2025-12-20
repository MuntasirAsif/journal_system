import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:journal_system/src/feature/admin/view/admin_home_scren.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_from_field.dart';
import '../../uer/view/home_screen.dart';
import '../view_model/auth_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (auth.status == AuthStatus.authenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (auth.role == 'admin') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const AdminHomeScreen()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const UserHomeScreen()),
          );
        }
      });
    }

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              20.verticalSpace,

              // Animation
              Lottie.asset(
                'assets/lottie/login.json',
                height: 150.h,
                fit: BoxFit.contain,
              ),

              10.verticalSpace,

              // Header
              Text(
                'Welcome Back!',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colorScheme.onBackground,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              16.verticalSpace,

              Text(
                'Reflect on your day, track your moods, and grow with every entry.',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),

              8.verticalSpace,

              Text(
                'Log in to continue your personal journal journey.',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurface.withAlpha(180),
                ),
                textAlign: TextAlign.center,
              ),

              10.verticalSpace,

              // Login Form Card
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .06),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: FormBuilder(
                  key: GlobalKey<FormBuilderState>(),
                  child: Builder(
                    builder: (context) {
                      final formKey = FormBuilder.of(context)!;

                      return Column(
                        children: [
                          // Email Field
                          CustomFormField(
                            name: 'email',
                            labelText: 'Email Address',
                            hintText: 'your.email@example.com',
                            prefix: Icon(
                              Icons.email_outlined,
                              color: colorScheme.primary,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validators: [
                              FormBuilderValidators.required(
                                errorText: 'Email is required',
                              ),
                              FormBuilderValidators.email(
                                errorText: 'Please enter a valid email',
                              ),
                            ],
                          ),

                          // Password Field
                          CustomFormField(
                            name: 'password',
                            labelText: 'Password',
                            hintText: 'Enter your password',
                            obscureText: auth.obscurePassword,
                            prefix: Icon(
                              Icons.lock_outline,
                              color: colorScheme.primary,
                            ),
                            onObscureToggle: auth.togglePasswordVisibility,
                            validators: [
                              FormBuilderValidators.required(
                                errorText: 'Password is required',
                              ),
                              FormBuilderValidators.minLength(
                                6,
                                errorText:
                                    'Password must be at least 6 characters',
                              ),
                            ],
                          ),

                          // Forgot Password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: Text(
                                'Forgot Password?',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),

                          10.verticalSpace,

                          // Login Button
                          GradientButton(
                            text: 'Log In',
                            isLoading: auth.status == AuthStatus.loading,
                            onPressed: auth.status == AuthStatus.loading
                                ? null
                                : () {
                                    if (!formKey.saveAndValidate()) return;
                                    final values = formKey.value;
                                    auth.login(
                                      email: values['email'] as String,
                                      password: values['password'] as String,
                                    );
                                  },
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

              30.verticalSpace,

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "New to Daily Journal? ",
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurface.withAlpha(
                        200,
                      ), // Slightly lighter than onSurface
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Navigator.pushNamed(context, '/register');
                    },
                    child: Text(
                      'Create Account',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              20.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
