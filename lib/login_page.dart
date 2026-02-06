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
  // this is what we can track what the user add the text side
  final _userEmail = TextEditingController();
  final _user_Name = TextEditingController();

  @override
  void dispose() {
    _userEmail:
    dispose();
    _userEmail:
    dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  "assets/frontier_university.png",
                  width: 90,
                  height: 140,
                ),
                const SizedBox(height: 20),
                Text(
                  "Continue to sig in",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                  textAlign: TextAlign.center,
                ),

                // TextFormField(
                //   decoration: InputDecoration(
                //
                //     labelText: 'userName',
                //     prefixIcon: Icon(Icons.verified_user_sharp),
                //
                //     border: OutlineInputBorder()
                //
                //   ),
                // ),
                SizedBox(height: 20),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: ("email"),
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: ("enter Password"),
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                    suffix: Icon(Icons.remove_red_eye_outlined),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 49,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      "login",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                        color: Colors.white,
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlue.shade400,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                    ),
                  ),
                ),
                // TextButton(
                //   onPressed: () {
                //     print("hello there");
                //   },
                //   child: Text("hello there"),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
