import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tv/domain/usecases/get_on_the_air_tv.dart';
import 'on_the_air_tv_event.dart';
import 'on_the_air_tv_state.dart';

class OnTheAirTvBloc extends Bloc<OnTheAirTvEvent, OnTheAirTvState> {
  final GetOnTheAirTv _getOnTheAirTv;

  OnTheAirTvBloc(this._getOnTheAirTv) : super(OnTheAirTvEmpty()) {
    on<FetchOnTheAirTv>((event, emit) async {
      emit(OnTheAirTvLoading());
      final result = await _getOnTheAirTv.execute();

      result.fold(
            (failure) => emit(OnTheAirTvError(failure.message)),
            (data) => emit(OnTheAirTvHasData(data)),
      );
    });
  }
}