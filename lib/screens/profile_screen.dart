import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
     // appBar: AppBar(title: Text("Profile")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            SizedBox(height: 16),
            Text("Yogisha", style: TextStyle(fontSize: 22)),
            SizedBox(height: 8),
            Text("Roll No: 2430256"),
            Text("Age: 19"),
            SizedBox(height: 16),
            Text("B.Tech ECSc"),
            Text("KIIT University"),
          ],
        ),
      ),
    );
  }
}
