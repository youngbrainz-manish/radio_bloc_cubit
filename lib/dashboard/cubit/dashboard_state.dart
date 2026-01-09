part of 'dashboard_cubit.dart';

class DashboardState extends Equatable {
  const DashboardState({this.index = 0});

  final int index;

  @override
  List<Object> get props => [index];
}
