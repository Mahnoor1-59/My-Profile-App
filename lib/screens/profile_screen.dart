import 'package:flutter/material.dart';
import '../models/profile.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Profile p = Profile.sample();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'About Me',
        child: const Icon(Icons.info),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AboutScreen()),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: const AssetImage('assets/images/profile.jpg'),
            ),
            const SizedBox(height: 12),
            Text(
              p.name,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              p.profession,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  p.bio,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 3,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email, color: Colors.indigo),
                    title: Text(p.email),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading: const Icon(Icons.phone, color: Colors.indigo),
                    title: Text(p.phone),
                  ),
                  const Divider(height: 0),
                  ListTile(
                    leading:
                    const Icon(Icons.location_on, color: Colors.indigo),
                    title: Text(p.location),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Skills',
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.indigo,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: p.skills.map((s) => Chip(label: Text(s))).toList(),
            ),
            const SizedBox(height: 20),
            const Text(
              'Follow Me',
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.indigo,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.link, color: Colors.indigo),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.code, color: Colors.indigo),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.share, color: Colors.indigo),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
