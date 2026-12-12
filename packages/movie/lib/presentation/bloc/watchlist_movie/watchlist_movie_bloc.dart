import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/domain/usecases/get_watchlist_movies.dart';
import 'package:movie/domain/usecases/get_watchlist_status.dart';
import 'package:movie/domain/usecases/remove_watchlist.dart';
import 'package:movie/domain/usecases/save_watchlist.dart';
import 'watchlist_movie_event.dart';
import 'watchlist_movie_state.dart';

class WatchlistMovieBloc
    extends Bloc<WatchlistMovieEvent, WatchlistMovieState> {
  final GetWatchlistMovies getWatchlistMovies;
  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlist saveWatchlist;
  final RemoveWatchlist removeWatchlist;

  WatchlistMovieBloc({
    required this.getWatchlistMovies,
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  }) : super(WatchlistMovieEmpty()) {
    on<FetchWatchlistMovies>((event, emit) async {
      emit(WatchlistMovieLoading());
      final result = await getWatchlistMovies.execute();

      result.fold(
            (failure) => emit(WatchlistMovieError(failure.message)),
            (data) => emit(WatchlistMovieHasData(data)),
      );
    });

    on<LoadWatchlistStatus>((event, emit) async {
      final status = await getWatchListStatus.execute(event.id);
      emit(WatchlistMovieStatus(status));
    });

    on<AddWatchlistMovie>((event, emit) async {
      final result = await saveWatchlist.execute(event.movie);

      result.fold(
            (failure) => emit(WatchlistMovieError(failure.message)),
            (message) {
          emit(WatchlistMovieMessage(message));
          emit(const WatchlistMovieStatus(true));
        },
      );
    });

    on<RemoveWatchlistMovie>((event, emit) async {
      final result = await removeWatchlist.execute(event.movie);

      result.fold(
            (failure) => emit(WatchlistMovieError(failure.message)),
            (message) {
          emit(WatchlistMovieMessage(message));
          emit(const WatchlistMovieStatus(false));
        },
      );
    });
  }
}