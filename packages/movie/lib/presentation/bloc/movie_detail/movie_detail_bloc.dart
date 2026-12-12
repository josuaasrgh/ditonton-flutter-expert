import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/domain/usecases/get_movie_detail.dart';
import 'package:movie/domain/usecases/get_movie_recommendations.dart';
import 'movie_detail_event.dart';
import 'movie_detail_state.dart';

class MovieDetailBloc extends Bloc<MovieDetailEvent, MovieDetailState> {
  final GetMovieDetail getMovieDetail;
  final GetMovieRecommendations getMovieRecommendations;

  MovieDetailBloc({
    required this.getMovieDetail,
    required this.getMovieRecommendations,
  }) : super(MovieDetailEmpty()) {
    on<FetchMovieDetail>((event, emit) async {
      emit(MovieDetailLoading());
      final detailResult = await getMovieDetail.execute(event.id);
      final recommendationResult =
      await getMovieRecommendations.execute(event.id);

      detailResult.fold(
            (failure) => emit(MovieDetailError(failure.message)),
            (movie) {
          recommendationResult.fold(
                (failure) => emit(MovieDetailError(failure.message)),
                (movies) => emit(MovieDetailHasData(movie, movies)),
          );
        },
      );
    });
  }
}