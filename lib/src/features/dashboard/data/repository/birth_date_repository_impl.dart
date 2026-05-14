import 'package:local_source/local_source.dart';

import '../../../../common/domain/birth_date_repository.dart';

final class BirthDateRepositoryImpl implements BirthDateRepository {
  const BirthDateRepositoryImpl({required LocalSource localSource}) : _localSource = localSource;

  final LocalSource _localSource;

  @override
  DateTime? get birthDate => _localSource.birthDate;

  @override
  Future<void> persistBirthDate(DateTime date) => _localSource.setBirthDate(date);
}
