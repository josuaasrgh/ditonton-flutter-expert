import 'package:equatable/equatable.dart';

abstract class OnTheAirTvEvent extends Equatable {
  const OnTheAirTvEvent();

  @override
  List<Object> get props => [];
}

class FetchOnTheAirTv extends OnTheAirTvEvent {}