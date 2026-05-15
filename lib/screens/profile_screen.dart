import 'package:flutter/material.dart';
import 'my_photos_screen.dart';
import 'my_journeys_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF00C7B3),
                  width: 4, // Viền dày hơn cho ảnh Profile lớn
                ),
                image: const DecorationImage(
                  image: AssetImage('assets/images/tuantran.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Tuan Tran",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "tuan.tran@fellow4u.com",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),
            _buildProfileOption(
              context,
              icon: Icons.photo_library_outlined,
              label: "My Photos",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MyPhotosScreen())),
            ),
            _buildProfileOption(
              context,
              icon: Icons.map_outlined,
              label: "My Journeys",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MyJourneysScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF00C7B3)),
      title: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
    );
  }
}
