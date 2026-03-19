import 'package:flutter/material.dart';

class notification extends StatelessWidget {
  notification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(
          child: Text("Notificatoin", style: TextStyle(fontWeight: FontWeight.bold),),
        ),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Current", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  width: 1,
                  color: Colors.grey,
                ),
              ),
              padding: EdgeInsets.all(10) ,
              child:Row(children: [
                Image.asset('assets/images/thedavinci.png', height: 50),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("The Da Vinci Code", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
                  SizedBox(height: 10),
                  Row(
                    spacing: 10,
                    children: [
                    Text("On the way", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),),
                    Icon(Icons.circle, color: Colors.grey,size: 5),
                    Text("1 items")
                  ],)
                ],)
              ],),
              
            ),
            SizedBox(height: 10),
            Text("October 2021", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1,
                  color: Colors.grey,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(10),
              child:Row(children: [
                Image.asset('assets/images/carriefisher.png', height: 50),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("Carrie Fisher", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Row(
                    spacing: 10,
                    children: [
                    Text("Delivered" , style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    Icon(Icons.circle, color: Colors.grey,size: 5),
                    Text("1 items")
                  ],)
                ],)
              ],),
              
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1,
                  color: Colors.grey,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              width: double.infinity,
              padding: EdgeInsets.all(10),
              child:Row(children: [
                Image.asset('assets/images/thewaiting.png', height: 50),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("The Waiting",  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Row(
                    spacing: 10,
                    children: [
                    Text("Delivered" , style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    Icon(Icons.circle, color: Colors.grey,size: 5),
                    Text("5 items")
                  ],)
                ],)
              ],),
              
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1,
                  color: Colors.grey,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              width: double.infinity,
              padding: EdgeInsets.all(10),
              child:Row(children: [
                Image.asset('assets/images/brightyoung.png' , height: 50),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text("Bright young",  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Row(
                    spacing: 10,
                    children: [
                    Text("cancelled", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    Icon(Icons.circle, color: Colors.grey,size: 5),
                    Text("2 items")
                  ],)
                ],)
              ],),
              
            ),
          ],
        )
      )
    );
  }
}
