import 'package:flutter/material.dart';
import 'user_repository.dart';

void main() {
  runApp(
    MaterialApp(
      home: MocktailTaskScreen(
        service: UserGreetingService(const _DemoUserRepository()),
      ),
    ),
  );
}

class _DemoUserRepository implements UserRepository {
  const _DemoUserRepository();

  @override
  Future<String> fetchUserName(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return 'User #$id';
  }
}

class MocktailTaskScreen extends StatefulWidget {
  final UserGreetingService service;

  const MocktailTaskScreen({super.key, required this.service});

  @override
  State<MocktailTaskScreen> createState() => _MocktailTaskScreenState();
}

class _MocktailTaskScreenState extends State<MocktailTaskScreen> {
  String _text = 'Нажмите кнопку';

  Future<void> _loadGreeting() async {
    setState(() => _text = 'Загрузка...');
    final greeting = await widget.service.greet(1);
    if (mounted) {
      setState(() => _text = greeting);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('17.5 Mocktail')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_text, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadGreeting,
              child: const Text('Получить приветствие'),
            ),
          ],
        ),
      ),
    );
  }
}