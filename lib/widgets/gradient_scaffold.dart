import 'package:flutter/material.dart';
import 'package:myapp/theme/app_theme.dart';

class GradientScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;

  const GradientScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: AppTheme.gradientBackground,
        child: body,
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
