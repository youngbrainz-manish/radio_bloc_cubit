import 'package:flutter/material.dart';
import 'package:myapp/theme/app_theme.dart';

class GradientContainer extends StatelessWidget {
  final Widget child;

  const GradientContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.gradientBackground,
      child: child,
    );
  }
}
