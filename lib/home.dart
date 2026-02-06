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
    return Scaffold(
      body: Container(
        child: Text("hello"),
        
      ),
    );
  }
}
