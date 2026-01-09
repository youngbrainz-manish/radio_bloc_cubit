import 'package:flutter/material.dart';
import 'package:myapp/widgets/gradient_scaffold.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: AppBar(title: const Text('News'),),
      body: const Center(
        child: Text(
          'News Screen',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
