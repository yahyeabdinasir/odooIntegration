import 'package:flutter/material.dart';
import 'package:odoologin/home.dart';
import 'package:odoologin/login_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      initialRoute: '/',
        routes: {
        "/" : (context )=> LoginScreen(),
          '/home' : (context) => HomeScreen(),
        },

        // MaterialApp.router()
      // title: 'Flutter Demo',
      // theme: ThemeData(
      //
      //   colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      // ),

    );
  }
}


