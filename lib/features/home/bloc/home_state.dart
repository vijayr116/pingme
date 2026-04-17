part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final String? errorMessage;
  final List<Map<String, dynamic>>? users;

  const HomeState({
    this.status = HomeStatus.initial,
    this.errorMessage,
    this.users,
  });
  HomeState copyWith({
    HomeStatus? status,
    String? errorMessage,
    List<Map<String, dynamic>>? users,
  }) {
    return HomeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      users: users ?? this.users,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
