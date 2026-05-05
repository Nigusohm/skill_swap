import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final TextEditingController offerController = TextEditingController();
  final TextEditingController wantController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Skills"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "What can you teach?",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            SizedBox(height: 8),

            TextField(
              controller: offerController,
              decoration: InputDecoration(
                hintText: "e.g. Flutter, Math, Design",
              ),
            ),

            SizedBox(height: 20),

            Text(
              "What do you want to learn?",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            SizedBox(height: 8),

            TextField(
              controller: wantController,
              decoration: InputDecoration(
                hintText: "e.g. Java, English, Public Speaking",
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF22C55E),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onPressed: () {
                if (offerController.text.isEmpty ||
                    wantController.text.isEmpty) {
                  return;
                }

                Navigator.pop(context, {
                  "offer": offerController.text,
                  "want": wantController.text,
                });
              },

              child: Text("Save Profile"),
            )
          ],
        ),
      ),
    );
  }
}