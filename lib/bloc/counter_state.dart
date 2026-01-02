part of 'counter_bloc.dart';

sealed class CounterState extends Equatable {
  const CounterState();
}

final class CounterInitial extends CounterState {
  @override
  List<Object> get props => [];
}

class CounterIncreamentState extends CounterState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class CounterDecrementState extends CounterState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}
