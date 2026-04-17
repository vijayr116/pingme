import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ping_me/features/home/repository/home_repository.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc({required this.repository})
    : super(HomeState(status: HomeStatus.initial)) {
    on<LoadUsers>(_onLoadusers);
  }
  Future<void> _onLoadusers(LoadUsers event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final users = await repository.fetchUsers();
      emit(state.copyWith(users: users, status: HomeStatus.success));
    } catch (e) {
      emit(
        state.copyWith(status: HomeStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
