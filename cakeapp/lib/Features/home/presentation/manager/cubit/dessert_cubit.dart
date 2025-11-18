// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:cakeapp/Features/home/data/models/desset_model.dart';
import 'package:cakeapp/Features/home/data/repos/dessert_repo.dart';
import 'package:meta/meta.dart';

part 'dessert_state.dart';

class DessertCubit extends Cubit<DessertState> {
  DessertCubit({required this.dessertRepo}) : super(DessertInitial());

  final DessertRepo dessertRepo;

  Future<void> getDesserts({required String keyword}) async {
    try {
      emit(DessertLoading());
      final dessert = await dessertRepo.searchDesserts(keyword);
      emit(DessertSuccess(dessetModel: dessert));
    } catch (e) {
      emit(DessertFailure(errMessage: e.toString()));
    }
  }
}
