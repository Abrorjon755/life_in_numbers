import '../birth_date_repository.dart';

final class PersistBirthDateUseCase {
  const PersistBirthDateUseCase({required BirthDateRepository repository}) : _repository = repository;

  final BirthDateRepository _repository;

  Future<void> call(DateTime birthDate) => _repository.persistBirthDate(birthDate);
}
