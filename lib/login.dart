import 'package:flutter/material.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => LogIn();
}

class LogIn extends State<login> {
  bool visible = true;
  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 100),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome Back👋",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Sign in your account!",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 30),

            Form(
              key: key,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Email",style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: controller1,

                    validator: (val) => (val!.isValidEmail() && val.isNotEmpty)
                        ? null
                        : 'Not Valid',
                    decoration: InputDecoration(
                      hintText: "Your email",
                      hintStyle: TextStyle(color:Colors.grey),
                      fillColor: Color.fromARGB(240, 240, 240, 240),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color.fromARGB(240, 240, 240, 240),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color.fromARGB(230, 230, 230, 230),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Text("Password",style: TextStyle(fontSize: 15 , fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: controller2,
                    validator: (val) => (val!.length > 8)? null: 'Not Valid',
                    obscureText: visible,
                    decoration: InputDecoration(
                      hintText: "Your password",
                      hintStyle: TextStyle(color:Colors.grey),
                      suffixIcon: IconButton(
                        icon: Icon(
                          visible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        ),
                        color: Colors.grey,
                        onPressed: () {
                          setState(() => visible = !visible);
                        },
                      ),
                      fillColor: Color.fromARGB(240, 240, 240, 240),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color.fromARGB(240, 240, 240, 240),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color.fromARGB(230, 230, 230, 230),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: .start,
              children: [
                Text(
                  "Forgot Passord?",
                  style: TextStyle(
                    color: Color(0xff54408C),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 10),
              ],
            ),
            SizedBox(height: 10),

            MaterialButton(
              onPressed: () {
                if (key.currentState!.validate()) {
                  Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
                }
              },
              color: Colors.deepPurple,
              minWidth: double.infinity,
              height: 40,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(width: 2, color: Colors.deepPurple),
              ),
              child: Text("LOGIN", style: TextStyle(color: Colors.white)),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 0,
              children: [
                Text("Don't hava an account?"),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed("signup");
                  },
                  child: Text("Sign up"),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Expanded(
                  child: Divider(
                    thickness: 0.5,
                    height: 1,
                    color: Colors.grey,
                    endIndent: 5,
                  ),
                ),
                Text(
                  "Or With",
                  style: TextStyle(fontWeight: FontWeight.w200, fontSize: 12),
                ),
                Expanded(
                  child: Divider(
                    thickness: 0.5,
                    height: 1,
                    color: Colors.grey,
                    endIndent: 5,
                  ),
                ),
              ],
            ),

            SizedBox(height: 15),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      width: 3,
                      color: const Color.fromARGB(240, 240, 240, 240),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                    Icon(Icons.g_mobiledata, color: Colors.blue, size: 25),
                    Text("Sign in with Google")
                  ],)
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      width: 3,
                      color: const Color.fromARGB(240, 240, 240, 240),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                    Icon(Icons.apple, size: 25),
                    Text("Sign in with Apple")
                  ],)
                ),
              ],
            ),
            SizedBox(height: 10),

            
          ],
        ),
      ),
    );
  }
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}