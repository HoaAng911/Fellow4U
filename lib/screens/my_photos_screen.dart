import 'package:flutter/material.dart';
import 'add_photos_screen.dart';

class MyPhotosScreen extends StatelessWidget {
  const MyPhotosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> photos = [
      'assets/images/anh4photo.jpg',
      'assets/images/anh3photo.jpg',
      'assets/images/anh2photo.jpg',
      'assets/images/anh1photo.jpg',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("My Photos", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: photos.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPhotosScreen())),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF00C7B3).withOpacity(0.5)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Color(0xFF00C7B3), size: 30),
                    Text("Add Photos", style: TextStyle(color: Color(0xFF00C7B3), fontSize: 10)),
                  ],
                ),
              ),
            );
          }
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(photos[index - 1], fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}
