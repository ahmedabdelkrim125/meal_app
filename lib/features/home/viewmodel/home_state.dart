part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {}

final class MealsLoading extends HomeState {}

final class HomeDataLoaded extends HomeState {
  final List<MealModel> meals;
  final int selectedIndex;

  const HomeDataLoaded(this.meals, this.selectedIndex);

  @override
  List<Object> get props => [meals, selectedIndex];
}

final class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
