import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/dashboard/cubit/dashboard_cubit.dart';
import 'package:myapp/dashboard/screens/favorite/favorite_screen.dart';
import 'package:myapp/dashboard/screens/home/home_screen.dart';
import 'package:myapp/dashboard/screens/news/news_screen.dart';
import 'package:myapp/dashboard/screens/settings/settings_screen.dart';
import 'package:myapp/widgets/gradient_scaffold.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Widget> _screens = const [
    HomeScreen(),
    NewsScreen(),
    FavoriteScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardCubit(),
      child: GradientScaffold(
        body: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            return _screens[state.index];
          },
        ),
        bottomNavigationBar: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            return BottomNavyBar(
              selectedIndex: state.index,
              onItemSelected: (index) {
                context.read<DashboardCubit>().setIndex(index);
              },
              items: <BottomNavyBarItem>[
                BottomNavyBarItem(
                  icon: const Icon(Icons.home),
                  title: const Text('Home'),
                  activeColor: Colors.red,
                ),
                BottomNavyBarItem(
                  icon: const Icon(Icons.newspaper),
                  title: const Text('News'),
                  activeColor: Colors.purpleAccent,
                ),
                BottomNavyBarItem(
                  icon: const Icon(Icons.favorite),
                  title: const Text('Favorite'),
                  activeColor: Colors.pink,
                ),
                BottomNavyBarItem(
                  icon: const Icon(Icons.settings),
                  title: const Text('Settings'),
                  activeColor: Colors.blue,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
