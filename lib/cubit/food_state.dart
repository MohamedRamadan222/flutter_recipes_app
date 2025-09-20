import 'package:equatable/equatable.dart';
import 'package:food_recipe/models/Food_model.dart';

abstract class FoodState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FoodInitial extends FoodState {}

class FoodLoading extends FoodState {}

class FoodLoaded extends FoodState {
  final List<FoodModel> foods;
  final bool isLoadingMore;

  FoodLoaded(this.foods, {this.isLoadingMore = false});

  @override
  List<Object?> get props => [foods, isLoadingMore];
}

class FoodError extends FoodState {
  final String message;

  FoodError(this.message);

  @override
  List<Object?> get props => [message];
}
