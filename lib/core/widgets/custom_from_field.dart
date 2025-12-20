import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'text_input_decoration.dart';

class CustomFormField extends StatelessWidget {
  final String name;
  final String? initialValue;
  final String labelText;
  final String hintText;
  final List<String? Function(String?)> validators;
  final int maxLine;
  final int animationDelay;
  final bool obscureText;
  final bool enabled;
  final TextInputType keyboardType;
  final VoidCallback? onObscureToggle;
  final ValueChanged<String?>? onChanged;
  final Widget? suffix;
  final Widget? prefix;
  final int errorMaxLines;
  final EdgeInsetsGeometry? contentPadding;
  final FocusNode? focusNode;

  const CustomFormField({
    super.key,
    required this.name,
    required this.labelText,
    required this.hintText,
    required this.validators,
    this.initialValue,
    this.maxLine = 1,
    this.animationDelay = 150,
    this.obscureText = false,
    this.enabled = true,
    this.keyboardType = TextInputType.text,
    this.onObscureToggle,
    this.onChanged,
    this.suffix,
    this.prefix,
    this.contentPadding,
    this.errorMaxLines = 1,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: FormBuilderTextField(
        name: name,
        initialValue: initialValue,
        enabled: enabled,
        maxLines: maxLine,
        focusNode: focusNode,
        keyboardType: keyboardType,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: inputTextStyle(),
        decoration:
            baseInputDecoration(
              labelText: labelText,
              hintText: hintText,
            ).copyWith(
              contentPadding: contentPadding,
              suffixIcon: onObscureToggle != null
                  ? IconButton(
                      icon: Icon(
                        obscureText ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey.shade700,
                      ),
                      onPressed: onObscureToggle,
                    )
                  : suffix,
              prefixIcon: prefix,
              errorMaxLines: errorMaxLines,
            ),
        obscureText: obscureText,
        onChanged: onChanged,
        validator: FormBuilderValidators.compose(validators),
      ).animate().fadeIn(delay: Duration(milliseconds: animationDelay)),
    );
  }
}
