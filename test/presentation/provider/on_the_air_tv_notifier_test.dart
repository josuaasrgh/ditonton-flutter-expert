import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/presentation/provider/on_the_air_tv_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'on_the_air_tv_notifier_test.mocks.dart';

@GenerateMocks([GetOnTheAirTv])
void main() {
  late MockGetOnTheAirTv mockGetOnTheAirTv;
  late OnTheAirTvNotifier notifier;
  late int listenerCallCount;

  setUp(() {
    listenerCallCount = 0;
    mockGetOnTheAirTv = MockGetOnTheAirTv();
    notifier = OnTheAirTvNotifier(getOnTheAirTv: mockGetOnTheAirTv)
      ..addListener(() {
        listenerCallCount++;
      });
  });

  final tTvList = <Tv>[testTv];

  test('should change state to loading when usecase is called', () {
    when(mockGetOnTheAirTv.execute()).thenAnswer((_) async => Right(tTvList));
    notifier.fetchOnTheAirTv();
    expect(notifier.state, RequestState.Loading);
    expect(listenerCallCount, 1);
  });

  test('should change TV data when data is gotten successfully', () async {
    when(mockGetOnTheAirTv.execute()).thenAnswer((_) async => Right(tTvList));
    await notifier.fetchOnTheAirTv();
    expect(notifier.state, RequestState.Loaded);
    expect(notifier.tvList, tTvList);
    expect(listenerCallCount, 2);
  });

  test('should return error when data is unsuccessful', () async {
    when(mockGetOnTheAirTv.execute())
        .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
    await notifier.fetchOnTheAirTv();
    expect(notifier.state, RequestState.Error);
    expect(notifier.message, 'Server Failure');
    expect(listenerCallCount, 2);
  });
}