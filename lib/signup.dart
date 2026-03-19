import 'package:flutter/material.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => SignUp();
}

class SignUp extends State<signup> {

  bool visible = true;
  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();
  TextEditingController controller3 = TextEditingController();
  GlobalKey<FormState> key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Container(
        margin: EdgeInsets.symmetric(vertical: 80, horizontal: 10),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            Text(
              "Sign Up",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              "Create account and choose favorite menu.",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 20),
            Expanded( child: Form(
              key: key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name", style: TextStyle(fontWeight: FontWeight.bold),),
                  TextFormField(
                    controller: controller1,
                    validator: (val) => val!.length > 3 ? null : "Not valid",
                    decoration: InputDecoration(
                      hintText: 'Username',
                      hintStyle: TextStyle(color:Colors.grey),
                      fillColor: const Color.fromARGB(240, 240, 240, 240),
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
                          color: Color.fromARGB(230, 230, 240, 240),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text("Email", style: TextStyle(fontWeight: FontWeight.bold),),
                  TextFormField(
                    controller: controller2,
                    validator: (val) =>
                        val!.isValidEmail() ? null : "Not Valid",
                    decoration: InputDecoration(
                      hintText: "Email",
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
                  SizedBox(height: 10),
                  Text("Password", style:TextStyle(fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: controller3,
                    validator: (val) => val!.length > 8 ? null : 'Not valid',
                    obscureText: visible,
                    decoration: InputDecoration(
                      fillColor: Color.fromARGB(240, 240, 240, 240),
                      filled: true,
                      hintText: "Password",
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
                  SizedBox(height: 30),

                  MaterialButton(
                    onPressed: () {
                      if (key.currentState!.validate()) {
                        Navigator.of(context).pushReplacementNamed("login");
                      }
                    },
                    color: Colors.deepPurple,
                    minWidth: double.infinity,
                    textColor: Colors.white,
                    height: 40,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(width: 2, color: Colors.deepPurple),
                    ),
                    child: Text(
                      "SIGN UP",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text("Already have an account?", style: TextStyle(color:Colors.grey)),

                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushNamed("login");
                        },
                        child: Text("Sign in"),
                      ),
                    ],
                  ),
          
      
                ],
              ),
            ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 60),
              child: Column(
                children: [
                  Text("By clicking Register, you agree to our", style: TextStyle(color:Colors.grey, fontSize: 12)),
                  Text("Terms and Data Policy.", style: TextStyle(color:Color(0xff54408C), fontSize: 12),)
                ],
              ),
            ),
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