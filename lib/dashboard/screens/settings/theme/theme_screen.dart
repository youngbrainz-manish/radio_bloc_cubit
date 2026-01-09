import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/theme/cubit/theme_cubit.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Theme'),),
          body: Column(
            children: [
              RadioListTile<ThemeMode>(
                title: const Text('Light'),
                value: ThemeMode.light,
                groupValue: state.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context.read<ThemeCubit>().setTheme(value);
                  }
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Dark'),
                value: ThemeMode.dark,
                groupValue: state.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context.read<ThemeCubit>().setTheme(value);
                  }
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('System'),
                value: ThemeMode.system,
                groupValue: state.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context.read<ThemeCubit>().setTheme(value);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
