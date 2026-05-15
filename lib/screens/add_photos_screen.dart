import 'package:flutter/material.dart';

class AddPhotosScreen extends StatelessWidget {
  const AddPhotosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> photos = [
      'assets/images/anh7addphoto.jpg',
      'assets/images/anh6addphoto.jpg',
      'assets/images/anh5addphoto.jpg',
      'assets/images/anh4photo.jpg',
      'assets/images/anh3photo.jpg',
      'assets/images/anh2photo.jpg',
      'assets/images/anh1photo.jpg',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Add Photos", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("DONE", style: TextStyle(color: Color(0xFF00C7B3), fontWeight: FontWeight.bold)),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: photos.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Container(
              decoration: BoxDecoration(
                color: const Color(0xFF00C7B3).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined, color: Color(0xFF00C7B3), size: 30),
                  Text("Take Photo", style: TextStyle(color: Color(0xFF00C7B3), fontSize: 10)),
                ],
              ),
            );
          }
          
          bool isSelected = index % 3 == 0; // Giả lập chọn ảnh

          return Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(photos[index - 1], fit: BoxFit.cover),
                ),
              ),
              Positioned(
                top: 5,
                right: 5,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? const Color(0xFF00C7B3) : Colors.black26,
                  ),
                  child: Icon(
                    isSelected ? Icons.check : null,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
