import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginStateFull();
  }
}

class LoginStateFull extends StatefulWidget {
  const LoginStateFull({super.key});

  @override
  State<LoginStateFull> createState() => _LoginStateFullState();
}

class _LoginStateFullState extends State<LoginStateFull> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    // color: Theme.of(context).primaryColor,
                    color: Colors.blue.shade50,

                    // shape: BoxShape.circle
                  ),
                  padding: EdgeInsetsGeometry.all(20),
                ),
                const SizedBox(height: 20),
                Text(
                  "hello",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                  textAlign: TextAlign.center,
                ),
                TextField(
                  decoration: InputDecoration(

                    label: Text("yahye"),
                    prefixIcon: Icon(Icons.lock),
                    
                    border: OutlineInputBorder()

                  ),


                  // "yahye",


                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                  textAlign: TextAlign.center,
                ),

                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
