import 'package:bloc_test/bloc_test.dart';
import 'package:core/common/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/domain/usecases/get_on_the_air_tv.dart';
import 'package:tv/presentation/bloc/on_the_air_tv/on_the_air_tv_bloc.dart';
import 'package:tv/presentation/bloc/on_the_air_tv/on_the_air_tv_event.dart';
import 'package:tv/presentation/bloc/on_the_air_tv/on_the_air_tv_state.dart';

import 'on_the_air_tv_bloc_test.mocks.dart';

@GenerateMocks([GetOnTheAirTv])
void main() {
  late OnTheAirTvBloc onTheAirTvBloc;
  late MockGetOnTheAirTv mockGetOnTheAirTv;

  setUp(() {
    mockGetOnTheAirTv = MockGetOnTheAirTv();
    onTheAirTvBloc = OnTheAirTvBloc(mockGetOnTheAirTv);
  });

  final tTv = Tv(
    backdropPath: 'backdropPath',
    firstAirDate: '2022-01-01',
    genreIds: const [1, 2, 3],
    id: 1,
    name: 'name',
    originCountry: const ['US'],
    originalLanguage: 'en',
    originalName: 'originalName',
    overview: 'overview',
    popularity: 1,
    posterPath: 'posterPath',
    voteAverage: 1,
    voteCount: 1,
  );
  final tTvList = <Tv>[tTv];

  test('initial state should be empty', () {
    expect(onTheAirTvBloc.state, OnTheAirTvEmpty());
  });

  blocTest<OnTheAirTvBloc, OnTheAirTvState>(
    'Should emit [Loading, HasData] when data is gotten successfully',
    build: () {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Right(tTvList));
      return onTheAirTvBloc;
    },
    act: (bloc) => bloc.add(FetchOnTheAirTv()),
    expect: () => [
      OnTheAirTvLoading(),
      OnTheAirTvHasData(tTvList),
    ],
    verify: (bloc) {
      verify(mockGetOnTheAirTv.execute());
    },
  );

  blocTest<OnTheAirTvBloc, OnTheAirTvState>(
    'Should emit [Loading, Error] when get data is unsuccessful',
    build: () {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return onTheAirTvBloc;
    },
    act: (bloc) => bloc.add(FetchOnTheAirTv()),
    expect: () => [
      OnTheAirTvLoading(),
      const OnTheAirTvError('Server Failure'),
    ],
    verify: (bloc) {
      verify(mockGetOnTheAirTv.execute());
    },
  );
}