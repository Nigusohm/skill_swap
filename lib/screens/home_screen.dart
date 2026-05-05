import 'package:flutter/material.dart';
import '../models/user.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  final String currentUser;

  HomeScreen({required this.currentUser});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<UserModel> users = [];

  @override
  void initState() {
    super.initState();

    // Fake users (DEMO GOLD 🔥)
    users = [
      UserModel(name: "Abel", offer: "Flutter", want: "UI Design"),
      UserModel(name: "Sara", offer: "Math", want: "Java"),
      UserModel(name: "John", offer: "English", want: "Coding"),
      UserModel(name: "Mahi", offer: "Photoshop", want: "Public Speaking"),
    ];
  }

  void addUser(String offer, String want) {
    setState(() {
      users.insert(
        0,
        UserModel(
          name: widget.currentUser,
          offer: offer,
          want: want,
        ),
      );
    });
  }

  bool isMatch(UserModel user) {
    // simple visual highlight logic
    return user.want.toLowerCase().contains("flutter") ||
        user.offer.toLowerCase().contains("flutter");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Find Matches"),
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];

          return Container(
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(15),
              border: isMatch(user)
                  ? Border.all(color: Color(0xFF22C55E), width: 2)
                  : null,
            ),
            child: ListTile(
              contentPadding: EdgeInsets.all(15),

              leading: CircleAvatar(
                backgroundColor: Color(0xFF22C55E),
                child: Text(user.name[0]),
              ),

              title: Text(user.name,
                  style: TextStyle(fontWeight: FontWeight.bold)),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text("🎯 Offers: ${user.offer}"),
                  Text("📚 Wants: ${user.want}"),
                ],
              ),

              trailing: Icon(Icons.chat_bubble_outline),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(userName: user.name),
                  ),
                );
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF22C55E),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProfileScreen(),
            ),
          );

          if (result != null) {
            addUser(result["offer"], result["want"]);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}