import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeSteteFull();
  }
}


class HomeSteteFull extends StatefulWidget {
  const HomeSteteFull({super.key});

  @override
  State<HomeSteteFull> createState() => _HomeSteteFullState();
}

class _HomeSteteFullState extends State<HomeSteteFull> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final uid = args?['uid'];
    final email = args?['email'] ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 64),
              const SizedBox(height: 16),
              Text(
                'Welcome',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              if (email.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('Signed in as $email', style: Theme.of(context).textTheme.bodyLarge),
              ],
              if (uid != null)
                Text('User ID: $uid', style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
