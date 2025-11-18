part of 'dessert_cubit.dart';

@immutable
sealed class DessertState {}

final class DessertInitial extends DessertState {}

final class DessertLoading extends DessertState {}

final class DessertFailure extends DessertState {
  final String errMessage;

  DessertFailure({required this.errMessage});
}

final class DessertSuccess extends DessertState {
  final List<DessetModel> dessetModel;

  DessertSuccess({required this.dessetModel});
}
