import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/trip_model.dart';
import '../../widgets/custom_header.dart';
import '../../widgets/trip_card.dart';
import '../../widgets/wishlist_card.dart';
import '../../providers/trip_provider.dart';
import '../profile/profile_screen.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    
    // Gọi API sau khi Frame đầu tiên được render
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TripProvider>(context, listen: false).fetchTrips();
    });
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
              onTap: (index) {
                // Có thể fetch data theo tab nếu muốn tối ưu
                String? status;
                if (index == 0) status = 'Current';
                if (index == 1) status = 'Next';
                if (index == 2) status = 'Past';
                if (index == 3) status = 'Wishlist';
                Provider.of<TripProvider>(context, listen: false).fetchTrips(status: status);
              },
            ),
          ),
          Expanded(
            child: Consumer<TripProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xFF00C7B3)));
                }
                
                if (provider.errorMessage != null) {
                  return Center(child: Text(provider.errorMessage!));
                }

                return TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTripList(provider.trips.where((t) => t.status == 'Current').toList()),
                    _buildTripList(provider.trips.where((t) => t.status == 'Next').toList()),
                    _buildTripList(provider.trips.where((t) => t.status == 'Past').toList()),
                    _buildWishlist(provider.trips.where((t) => t.status == 'Wishlist').toList()),
                  ],
                );
              },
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
    if (trips.isEmpty) return const Center(child: Text("No trips found"));
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return TripCard(trip: trips[index]);
      },
    );
  }

  Widget _buildWishlist(List<Trip> trips) {
    if (trips.isEmpty) return const Center(child: Text("Wishlist is empty"));
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        return WishlistCard(trip: trips[index]);
      },
    );
  }
}
