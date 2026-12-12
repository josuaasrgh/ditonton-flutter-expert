import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tv/domain/usecases/search_tv.dart';
import 'tv_search_event.dart';
import 'tv_search_state.dart';

class TvSearchBloc extends Bloc<TvSearchEvent, TvSearchState> {
  final SearchTv _searchTv;

  TvSearchBloc(this._searchTv) : super(TvSearchEmpty()) {
    on<OnTvQueryChanged>((event, emit) async {
      final query = event.query;

      emit(TvSearchLoading());
      final result = await _searchTv.execute(query);

      result.fold(
            (failure) => emit(TvSearchError(failure.message)),
            (data) => emit(TvSearchHasData(data)),
      );
    });
  }
}