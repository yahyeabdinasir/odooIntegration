import 'package:flutter/material.dart';
import 'package:odoologin/screens/userScreen.dart';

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
  int _curentIndex = 0;
  @override
  Widget build(BuildContext context) {


    final List<Widget> Screens = [
      MyHomeUser(),

      Text("hello index 1"),
      Text("hello index 2"),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Home'),
      centerTitle: true,
        backgroundColor: Theme.of(context).primaryColorLight,
      ),
      body: Screens[_curentIndex],

        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Theme.of(context).colorScheme.onPrimaryContainer,
          unselectedItemColor: Theme.of(context).colorScheme.inverseSurface,
          items: <BottomNavigationBarItem>[

            BottomNavigationBarItem(icon: Icon(Icons.person), label: "person"),
            BottomNavigationBarItem(icon: Icon(Icons.list),label: "list"),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: "favorite",
            ),



          ],
          onTap: (index) {
            setState(() {
              _curentIndex = index;

            });

            print(index);
          },
          elevation: 0,
        )
    );
  }
}
