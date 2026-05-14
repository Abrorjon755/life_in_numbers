import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/milestone_entity.dart';
import '../../domain/usecase/add_milestone_use_case.dart';
import '../../domain/usecase/delete_milestone_use_case.dart';
import '../../domain/usecase/get_milestones_use_case.dart';
import 'milestones_cubit_state.dart';

final class MilestonesCubit extends Cubit<MilestonesCubitState> {
  MilestonesCubit({
    required GetMilestonesUseCase getMilestonesUseCase,
    required AddMilestoneUseCase addMilestoneUseCase,
    required DeleteMilestoneUseCase deleteMilestoneUseCase,
  }) : _getMilestonesUseCase = getMilestonesUseCase,
       _addMilestoneUseCase = addMilestoneUseCase,
       _deleteMilestoneUseCase = deleteMilestoneUseCase,
       super(const MilestonesCubitState()) {
    load();
  }

  final GetMilestonesUseCase _getMilestonesUseCase;
  final AddMilestoneUseCase _addMilestoneUseCase;
  final DeleteMilestoneUseCase _deleteMilestoneUseCase;

  Future<void> load() async {
    if (state.status.isLoading) return;
    emit(state.copyWith(status: .loading, action: .load, errorMessage: null));
    try {
      final items = await _getMilestonesUseCase();
      emit(state.copyWith(status: .success, action: .load, items: items));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .load, errorMessage: e.toString()));
    }
  }

  Future<void> add({
    required String title,
    required String? description,
    required DateTime date,
    required MilestoneCategory category,
    required String iconName,
  }) async {
    emit(state.copyWith(status: .loading, action: .add, errorMessage: null));
    try {
      await _addMilestoneUseCase(
        title: title,
        description: description,
        date: date,
        category: category,
        iconName: iconName,
      );
      final items = await _getMilestonesUseCase();
      emit(state.copyWith(status: .success, action: .add, items: items));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .add, errorMessage: e.toString()));
    }
  }

  Future<void> delete(String id) async {
    emit(state.copyWith(status: .loading, action: .delete, errorMessage: null));
    try {
      await _deleteMilestoneUseCase(id: id);
      final items = await _getMilestonesUseCase();
      emit(state.copyWith(status: .success, action: .delete, items: items));
    } catch (e) {
      emit(state.copyWith(status: .error, action: .delete, errorMessage: e.toString()));
    }
  }
}
