import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tv/domain/usecases/get_tv_watchlist_status.dart';
import 'package:tv/domain/usecases/get_watchlist_tv.dart';
import 'package:tv/domain/usecases/remove_tv_watchlist.dart';
import 'package:tv/domain/usecases/save_tv_watchlist.dart';
import 'watchlist_tv_event.dart';
import 'watchlist_tv_state.dart';

class WatchlistTvBloc extends Bloc<WatchlistTvEvent, WatchlistTvState> {
  final GetWatchlistTv getWatchlistTv;
  final GetTvWatchlistStatus getTvWatchlistStatus;
  final SaveTvWatchlist saveTvWatchlist;
  final RemoveTvWatchlist removeTvWatchlist;

  WatchlistTvBloc({
    required this.getWatchlistTv,
    required this.getTvWatchlistStatus,
    required this.saveTvWatchlist,
    required this.removeTvWatchlist,
  }) : super(WatchlistTvEmpty()) {
    on<FetchWatchlistTv>((event, emit) async {
      emit(WatchlistTvLoading());
      final result = await getWatchlistTv.execute();

      result.fold(
            (failure) => emit(WatchlistTvError(failure.message)),
            (data) => emit(WatchlistTvHasData(data)),
      );
    });

    on<LoadWatchlistTvStatus>((event, emit) async {
      final status = await getTvWatchlistStatus.execute(event.id);
      emit(WatchlistTvStatus(status));
    });

    on<AddWatchlistTv>((event, emit) async {
      final result = await saveTvWatchlist.execute(event.tv);

      result.fold(
            (failure) => emit(WatchlistTvError(failure.message)),
            (message) {
          emit(WatchlistTvMessage(message));
          emit(const WatchlistTvStatus(true));
        },
      );
    });

    on<RemoveWatchlistTv>((event, emit) async {
      final result = await removeTvWatchlist.execute(event.tv);

      result.fold(
            (failure) => emit(WatchlistTvError(failure.message)),
            (message) {
          emit(WatchlistTvMessage(message));
          emit(const WatchlistTvStatus(false));
        },
      );
    });
  }
}