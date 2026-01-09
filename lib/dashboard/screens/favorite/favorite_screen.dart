import 'package:flutter/material.dart';
import 'package:myapp/widgets/gradient_scaffold.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: AppBar(title: const Text('Favorite'),),
      body: const Center(
        child: Text(
          'Favorite Screen',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
