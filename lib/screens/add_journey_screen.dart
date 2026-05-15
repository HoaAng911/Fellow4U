import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';
import '../models/journey_model.dart';

class AddJourneyScreen extends StatefulWidget {
  const AddJourneyScreen({super.key});

  @override
  State<AddJourneyScreen> createState() => _AddJourneyScreenState();
}

class _AddJourneyScreenState extends State<AddJourneyScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  List<XFile> _selectedImages = [];
  bool _isLoading = false;

  /// Chọn nhiều ảnh từ thư viện
  Future<void> _pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _selectedImages = images;
      });
    }
  }

  /// Xử lý upload ảnh và lưu hành trình
  Future<void> _handleSave() async {
    final name = _nameController.text.trim();
    final location = _locationController.text.trim();

    if (name.isEmpty || location.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Upload từng ảnh lên server và lấy URL
      List<String> imageUrls = [];
      for (XFile image in _selectedImages) {
        final url = await ApiService.uploadPhoto(image);
        if (url != null) {
          imageUrls.add(url);
        }
      }

      // 2. Tạo đối tượng Journey
      final journey = Journey(
        title: name,
        location: location,
        date: DateTime.now().toString().split(' ')[0], // Format: YYYY-MM-DD
        images: imageUrls,
      );

      // 3. Gọi API tạo mới
      final success = await ApiService.createJourney(journey);

      if (mounted) {
        setState(() => _isLoading = false);
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
             const SnackBar(content: Text("Journey created successfully!"), backgroundColor: Colors.green),
          );
          Navigator.pop(context, true); 
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Failed to create journey"), backgroundColor: Colors.red),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Add Journey", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          _isLoading 
            ? const Center(child: Padding(padding: EdgeInsets.only(right: 16), child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))))
            : TextButton(
                onPressed: _handleSave,
                child: const Text("DONE", style: TextStyle(color: Color(0xFF00C7B3), fontWeight: FontWeight.bold)),
              ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInputField("Name", "Journey's Name", _nameController),
            const SizedBox(height: 30),
            _buildInputField("Location", "Location of Journey", _locationController),
            const SizedBox(height: 40),

            // Hiển thị preview ảnh đã chọn
            if (_selectedImages.isNotEmpty) ...[
              const Text("Photos", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedImages.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: kIsWeb 
                          ? Image.network(_selectedImages[index].path, width: 100, height: 100, fit: BoxFit.cover)
                          : Image.file(File(_selectedImages[index].path), width: 100, height: 100, fit: BoxFit.cover),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],

            GestureDetector(
              onTap: _pickImages,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF00C7B3).withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.camera_alt_outlined, color: Color(0xFF00C7B3), size: 30),
                    const SizedBox(height: 8),
                    Text(
                      _selectedImages.isEmpty ? "Upload Photos" : "Change Photos", 
                      style: const TextStyle(color: Color(0xFF00C7B3))
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400]),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey[300]!)),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF00C7B3))),
          ),
        ),
      ],
    );
  }
}
