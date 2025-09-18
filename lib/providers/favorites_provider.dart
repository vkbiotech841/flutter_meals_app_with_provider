import 'package:flutter_meals_app/models/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class FavoriteMealsNotifier extends StateNotifier<List<Meal>> {
  // Initialization or setting a initial data. We pass initial data to super();
  FavoriteMealsNotifier() : super([]);

  // 'state' is global available property of the notifier class.
  //Here 'state' holds the data;
  // state data can't be mutated. it can only be reassigned.
  // it can only be replaced. that means add or remove method the list will not work.

  bool toggleMealFavoriteStatus(Meal meal) {
    final mealIsFavorite = state.contains(meal);

    if (mealIsFavorite) {
      // here is instead of removing a meal, we are filtering non-matched meals by id.
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoritesMealsProvider = StateNotifierProvider((ref) {
  return FavoriteMealsNotifier();
});
