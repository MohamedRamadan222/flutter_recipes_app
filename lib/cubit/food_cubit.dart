import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_recipe/cubit/food_state.dart';
import 'package:food_recipe/data/food_api.dart';

class FoodCubit extends Cubit<FoodState> {
  final FoodApi api;
  int _skip = 0;
  final int _limit = 10;
  bool _isFetching = false;

  FoodCubit(this.api) : super(FoodInitial());

  Future<void> getFoods({bool loadMore = false}) async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      if (!loadMore) {
        emit(FoodLoading());
        _skip = 0;
      } else {
        if (state is FoodLoaded) {
          final currentFoods = (state as FoodLoaded).foods;
          emit(FoodLoaded(currentFoods, isLoadingMore: true));
        }
      }

      final foods = await api.fetchFood(limit: _limit, skip: _skip);

      if (state is FoodLoaded && loadMore) {
        final currentFoods = (state as FoodLoaded).foods;
        emit(FoodLoaded([...currentFoods, ...foods]));
      } else {
        emit(FoodLoaded(foods));
      }

      _skip += _limit;
    } catch (e) {
      emit(FoodError("Have an Error ${e.toString()}"));
    } finally {
      _isFetching = false;
    }
  }
}
