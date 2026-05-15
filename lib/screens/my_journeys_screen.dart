import 'package:flutter/material.dart';
import 'add_journey_screen.dart';
import '../services/api_service.dart';
import '../models/journey_model.dart';

class MyJourneysScreen extends StatefulWidget {
  const MyJourneysScreen({super.key});

  @override
  State<MyJourneysScreen> createState() => _MyJourneysScreenState();
}

class _MyJourneysScreenState extends State<MyJourneysScreen> {
  List<Journey> _journeys = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchJourneys();
  }

  Future<void> _fetchJourneys() async {
    setState(() => _isLoading = true);
    final journeys = await ApiService.getMyJourneys();
    setState(() {
      _journeys = journeys;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("My Journeys", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black),
            onPressed: _fetchJourneys,
          )
        ],
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : RefreshIndicator(
            onRefresh: _fetchJourneys,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const AddJourneyScreen())
                        );
                        if (result == true) {
                          _fetchJourneys(); // Refresh lại danh sách sau khi thêm thành công
                        }
                      },
                      icon: const Icon(Icons.add, color: Color(0xFF00C7B3)),
                      label: const Text("Add Journey", style: TextStyle(color: Color(0xFF00C7B3))),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        side: const BorderSide(color: Color(0xFF00C7B3)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  
                  if (_journeys.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(top: 50),
                      child: Center(child: Text("No journeys found. Add your first trip!")),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _journeys.length,
                      itemBuilder: (context, index) {
                        final journey = _journeys[index];
                        return _buildJourneyCard(journey);
                      },
                    ),
                ],
              ),
            ),
          ),
    );
  }

  Widget _buildJourneyCard(Journey journey) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (journey.images.isNotEmpty) 
            _buildCollage(journey.images)
          else 
            Container(height: 200, color: Colors.grey[200], child: const Center(child: Icon(Icons.image, color: Colors.grey))),
          
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(journey.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'delete') {
                          final confirm = await _showDeleteConfirm();
                          if (confirm == true) {
                            final success = await ApiService.deleteJourney(journey.id!);
                            if (success) _fetchJourneys();
                          }
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(value: 'delete', child: Text("Delete", style: TextStyle(color: Colors.red))),
                      ],
                      icon: const Icon(Icons.more_horiz, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Color(0xFF00C7B3), size: 16),
                    const SizedBox(width: 4),
                    Text(journey.location, style: const TextStyle(color: Color(0xFF00C7B3), fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(journey.date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    Row(
                      children: [
                        const Icon(Icons.favorite_border, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text("${journey.likes} Likes", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showDeleteConfirm() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Journey?"),
        content: const Text("This action cannot be undone."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("CANCEL")),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text("DELETE", style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }

  Widget _buildCollage(List<String> images) {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16)),
              child: _displayImage(images[0]),
            ),
          ),
          if (images.length > 1) ...[
            const SizedBox(width: 2),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(topRight: Radius.circular(16)),
                      child: _displayImage(images[1], width: double.infinity),
                    ),
                  ),
                  if (images.length > 2) ...[
                    const SizedBox(height: 2),
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned.fill(child: _displayImage(images[2])),
                          if (images.length > 3)
                            Container(
                              color: Colors.black26,
                              child: Center(
                                child: Text("+${images.length - 2}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _displayImage(String path, {double? width, double? height}) {
    if (path.startsWith('http') || path.startsWith('/uploads')) {
      final fullUrl = path.startsWith('http') ? path : '${ApiService.baseStaticUrl}$path';
      return Image.network(fullUrl, fit: BoxFit.cover, width: width, height: height,
        errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[200], child: const Icon(Icons.broken_image)),
      );
    } else {
      // Fallback cho assets (nếu còn)
      return Image.asset(path, fit: BoxFit.cover, width: width, height: height,
        errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[200], child: const Icon(Icons.image)),
      );
    }
  }
}
