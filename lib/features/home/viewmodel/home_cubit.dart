// home_cubit.dart

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:test_app/features/home/models/meal_model.dart';
import 'package:test_app/core/services/firebase_service.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final FirebaseService fireService;
  List<MealModel> meals = [];
  List<MealModel> filteredMeals = [];
  int selectedIndex = 0;

  HomeCubit(this.fireService) : super(HomeInitial());

  Future<void> getMeals() async {
    emit(MealsLoading());
    try {
      meals = await fireService.getData();
      filteredMeals = meals;
      selectedIndex = 0;
      emit(HomeDataLoaded(filteredMeals, selectedIndex));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void getMealsByCategory(String mealType, int index) {
    try {
      selectedIndex = index;
      if (mealType.toLowerCase() == 'all') {
        filteredMeals = meals;
      } else {
        filteredMeals = meals.where((meal) {
          return meal.mealType.toLowerCase() == mealType.toLowerCase();
        }).toList();
      }
      emit(HomeDataLoaded(filteredMeals, selectedIndex));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
