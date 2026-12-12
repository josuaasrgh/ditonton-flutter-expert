import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tv/domain/usecases/get_tv_detail.dart';
import 'package:tv/domain/usecases/get_tv_recommendations.dart';
import 'tv_detail_event.dart';
import 'tv_detail_state.dart';

class TvDetailBloc extends Bloc<TvDetailEvent, TvDetailState> {
  final GetTvDetail getTvDetail;
  final GetTvRecommendations getTvRecommendations;

  TvDetailBloc({
    required this.getTvDetail,
    required this.getTvRecommendations,
  }) : super(TvDetailEmpty()) {
    on<FetchTvDetail>((event, emit) async {
      emit(TvDetailLoading());
      final detailResult = await getTvDetail.execute(event.id);
      final recommendationResult =
      await getTvRecommendations.execute(event.id);

      detailResult.fold(
            (failure) => emit(TvDetailError(failure.message)),
            (tv) {
          recommendationResult.fold(
                (failure) => emit(TvDetailError(failure.message)),
                (tvShows) => emit(TvDetailHasData(tv, tvShows)),
          );
        },
      );
    });
  }
}