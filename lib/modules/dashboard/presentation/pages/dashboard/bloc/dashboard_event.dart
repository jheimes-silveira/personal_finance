import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class LoadDashboardData extends DashboardEvent {
  final DateTime date;

  const LoadDashboardData({required this.date});

  @override
  List<Object?> get props => [date];
}

class ChangeMonth extends DashboardEvent {
  final DateTime date;

  const ChangeMonth({required this.date});

  @override
  List<Object?> get props => [date];
}

class ErrorLoadDashboard extends DashboardEvent {}
