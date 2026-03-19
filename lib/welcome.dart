import 'package:flutter/material.dart';

class dataModel {
  String imageUrl;
  String title;
  String description;
  dataModel({
    required this.imageUrl,
    required this.title,
    required this.description,
  });
}

class welcome extends StatelessWidget {
  const welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.map, color: Colors.deepPurple, size: 100),
                SizedBox(height: 10),
                Text(
                  "Hello!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Best place to write life stories and share your journey experiences.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w200),
                ),
                SizedBox(height: 10),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed("login");
                  },
                  color: Colors.deepPurple,
                  textColor: Colors.white,
                  minWidth: double.infinity,
                  height: 40,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("LOGIN"),
                ),
                SizedBox(height: 10),
                MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed("signup");
                  },
                  color: Colors.white,
                  textColor: Colors.deepPurple,
                  minWidth: double.infinity,
                  height: 40,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.deepPurple, width: 2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("SIGNUP"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
