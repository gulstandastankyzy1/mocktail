abstract class UserRepository {
  Future<String> fetchUserName(int id);
}

class UserGreetingService {
  final UserRepository _repository;

  const UserGreetingService(this._repository);

  Future<String> greet(int id) async {
    final name = await _repository.fetchUserName(id);
    return 'Привет, $name!';
  }
}