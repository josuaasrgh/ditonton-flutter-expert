import 'package:equatable/equatable.dart';
import 'package:tv/domain/entities/tv_detail.dart';

abstract class WatchlistTvEvent extends Equatable {
  const WatchlistTvEvent();

  @override
  List<Object> get props => [];
}

class FetchWatchlistTv extends WatchlistTvEvent {}

class LoadWatchlistTvStatus extends WatchlistTvEvent {
  final int id;

  const LoadWatchlistTvStatus(this.id);

  @override
  List<Object> get props => [id];
}

class AddWatchlistTv extends WatchlistTvEvent {
  final TvDetail tv;

  const AddWatchlistTv(this.tv);

  @override
  List<Object> get props => [tv];
}

class RemoveWatchlistTv extends WatchlistTvEvent {
  final TvDetail tv;

  const RemoveWatchlistTv(this.tv);

  @override
  List<Object> get props => [tv];
}