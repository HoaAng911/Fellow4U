      import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import '../widgets/custom_header.dart';
import '../widgets/trip_card.dart';
import '../widgets/wishlist_card.dart';
import '../services/api_service.dart';
import 'profile_screen.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Trạng thái dữ liệu và loading
  List<Trip> currentTrips = [];
  List<Trip> nextTrips = [];
  List<Trip> pastTrips = [];
  List<Trip> wishlistTrips = [];
  bool isLoading = true;


  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _fetchData(); // Gọi hàm lấy dữ liệu từ Backend
  }

  Future<void> _fetchData() async {
    setState(() => isLoading = true);
    
    // Gọi API song song để tối ưu tốc độ
    final results = await Future.wait([
      ApiService.getTrips(status: 'Current'),
      ApiService.getTrips(status: 'Next'),
      ApiService.getTrips(status: 'Past'),
      ApiService.getTrips(status: 'Wishlist'),
    ]);

    if (mounted) {
      setState(() {
        currentTrips = results[0];
        nextTrips = results[1];
        pastTrips = results[2];
        wishlistTrips = results[3];
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          const CustomHeader(title: "My Trips"),
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF00C7B3),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFF00C7B3),
              isScrollable: true,
              tabs: const [
                Tab(text: "Current Trips"),
                Tab(text: "Next Trips"),
                Tab(text: "Past Trips"),
                Tab(text: "Wish List"),
              ],
            ),
          ),
          Expanded(
            child: isLoading 
              ? const Center(child: CircularProgressIndicator(color: Color(0xFF00C7B3)))
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTripList(currentTrips),
                    _buildTripList(nextTrips),
                    _buildTripList(pastTrips),
                    _buildWishlist(wishlistTrips),
                  ],
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF00C7B3),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00C7B3),
        unselectedItemColor: Colors.grey,
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: "My Trips"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
        ],
      ),
    );
  }

  Widget _buildTripList(List<Trip> trips) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return TripCard(trip: trips[index]);
      },
    );
  }

  Widget _buildWishlist(List<Trip> trips) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return WishlistCard(trip: trips[index]);
      },
    );
  }
}
