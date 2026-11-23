import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_application_1/user_repository.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository repository;
  late UserGreetingService service;

  setUp(() {
    repository = MockUserRepository();
    service = UserGreetingService(repository);
  });

  test('returns greeting using mocked repository', () async {
    when(() => repository.fetchUserName(1))
        .thenAnswer((_) async => 'Gulstan');

    final result = await service.greet(1);

    expect(result, 'Привет, Gulstan!');
    verify(() => repository.fetchUserName(1)).called(1);
  });
}