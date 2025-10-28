import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyPage(),
    );
  }
}

class MyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ======= القسم العلوي =======
            Container(
              width: double.infinity,
              color: Colors.lightBlue,
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('Image/ahmed.png'),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Ahmed Saeed Bazhir",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Flutter Developer",
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),

            // ======= معلومات الاتصال =======
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(

                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(

                    children: const [



                      ListTile(

                        leading: Icon(Icons.email, color: Colors.blueGrey),
                        title: Text("Email"),
                        subtitle: Text("ssghyd352@gmail.com"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.blueGrey),
                        title: Text("Phone"),
                        subtitle: Text("777560252"),

                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ======= المهارات =======
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Skills",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      SkillItem("Flutter & Dart"),
                      SkillItem("Git & GitHub"),
                    ],
                  ),
                ),
              ),
            ),

            // ======= الاهتمامات =======
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Interests",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      InterestItem("Programming"),
                      InterestItem("Reading "),
                      InterestItem("Mobile App Development"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======= عناصر مخصصة للعرض =======
class SkillItem extends StatelessWidget {
  final String skill;
  const SkillItem(this.skill);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.star, color: Colors.blueGrey, size: 20),
          const SizedBox(width: 8),
          Text(skill, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

class InterestItem extends StatelessWidget {
  final String interest;
  const InterestItem(this.interest);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.favorite, color: Colors.redAccent, size: 20),
          const SizedBox(width: 8),
          Text(interest, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}