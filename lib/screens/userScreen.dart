import 'package:flutter/material.dart';
class MyHomeUser extends StatelessWidget {
  const MyHomeUser({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyUserWidget();
  }
}


class MyUserWidget extends StatefulWidget {
  const MyUserWidget({super.key});

  @override
  State<MyUserWidget> createState() => _MyUserWidgetState();
}

class _MyUserWidgetState extends State<MyUserWidget> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final uid = args?['uid'];
    final email = args?['email'] ?? '';
    final Style = Theme.of(context).textTheme.headlineMedium ;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person, color: Colors.green, size: 64),
              const SizedBox(height: 16),
              Text(
                'Welcome',
                style: Style,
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
