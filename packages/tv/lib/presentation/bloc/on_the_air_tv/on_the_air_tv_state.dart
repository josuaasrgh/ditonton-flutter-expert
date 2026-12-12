import 'package:equatable/equatable.dart';
import 'package:tv/domain/entities/tv.dart';

abstract class OnTheAirTvState extends Equatable {
  const OnTheAirTvState();

  @override
  List<Object> get props => [];
}

class OnTheAirTvEmpty extends OnTheAirTvState {}

class OnTheAirTvLoading extends OnTheAirTvState {}

class OnTheAirTvError extends OnTheAirTvState {
  final String message;

  const OnTheAirTvError(this.message);

  @override
  List<Object> get props => [message];
}

class OnTheAirTvHasData extends OnTheAirTvState {
  final List<Tv> result;

  const OnTheAirTvHasData(this.result);

  @override
  List<Object> get props => [result];
}