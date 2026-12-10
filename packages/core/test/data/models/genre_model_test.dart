import 'package:core/data/models/genre_model.dart';
import 'package:core/domain/entities/genre.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tGenreModel = GenreModel(id: 1, name: 'Action');
  final tGenre = Genre(id: 1, name: 'Action');

  test('should be a subclass of Genre entity', () {
    final result = tGenreModel.toEntity();
    expect(result, tGenre);
  });

  test('should return a valid model from JSON', () {
    final Map<String, dynamic> jsonMap = {'id': 1, 'name': 'Action'};
    final result = GenreModel.fromJson(jsonMap);
    expect(result, tGenreModel);
  });

  test('should return a JSON map containing proper data', () {
    final result = tGenreModel.toJson();
    expect(result, {'id': 1, 'name': 'Action'});
  });
}