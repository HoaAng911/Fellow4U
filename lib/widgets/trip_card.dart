import 'package:flutter/material.dart';
import '../screens/payment_flow_screen.dart';
import '../screens/trip_detail_screen.dart';
import '../models/trip_model.dart';

class TripCard extends StatelessWidget {
  final Trip trip;

  const TripCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  trip.imageUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
              if (trip.status == 'Current')
                Positioned(
                  top: 10,
                  left: 10,
                  child: _buildBadge(Icons.check, "Mark Finished", Colors.white.withOpacity(0.9), Colors.black87),
                ),
              if (trip.status == 'Waiting')
                Positioned(
                  top: 10,
                  left: 10,
                  child: _buildBadge(null, "Waiting", Colors.black.withOpacity(0.3), Colors.white),
                ),
              if (trip.status == 'Bidding')
                Positioned(
                  top: 10,
                  left: 10,
                  child: _buildBadge(null, "Bidding", Colors.black.withOpacity(0.3), Colors.white),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.white, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        trip.location,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              if (trip.status != 'Current')
                Positioned(
                  top: 10,
                  right: 10,
                  child: Icon(Icons.more_horiz, color: Colors.white),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trip.title,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      _buildInfoRow(Icons.calendar_today_outlined, trip.date),
                      const SizedBox(height: 4),
                      _buildInfoRow(Icons.access_time, trip.time),
                      const SizedBox(height: 4),
                      _buildInfoRow(Icons.person_outline, trip.isGuideAssigned ? trip.guideName : "Choose another Guide"),
                    ],
                  ),
                ),
                if (trip.status == 'Bidding')
                  _buildStackedAvatars()
                else if (!trip.isGuideAssigned)
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Color(0xFF00C7B3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person, color: Colors.white, size: 30),
                  )
                else
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF00C7B3),
                        width: 2.5,
                      ),
                      image: DecorationImage(
                        image: AssetImage(trip.guideImageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TripDetailScreen(trip: trip),
                      ),
                    );
                  },
                  child: _buildButton("Detail", context),
                ),
                if (!trip.isGuideAssigned) ...[
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      // Xử lý chọn guide khác
                    },
                    child: _buildButton("Choose another Guide", context),
                  ),
                ] else ...[
                  if (trip.status == 'Next' || trip.status == 'Bidding') ...[
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        // Xử lý chat
                      },
                      child: _buildButton("Chat", context, isOutline: true),
                    ),
                  ],
                  if (trip.status == 'Next') ...[
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentFlowScreen(trip: trip),
                          ),
                        );
                      },
                      child: _buildButton("Pay", context, isOutline: true),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(IconData? icon, String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: Colors.grey),
            const SizedBox(width: 4),
          ],
          Text(text, style: TextStyle(fontSize: 12, color: textColor, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildStackedAvatars() {
    return SizedBox(
      width: 80,
      height: 60,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF00C7B3),
                  width: 2,
                ),
                image: const DecorationImage(
                  image: AssetImage('assets/images/tuantran.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            left: 25,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
                color: const Color(0xFF00C7B3),
              ),
              child: const Center(
                child: Text("+3", style: TextStyle(color: Colors.white, fontSize: 14)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildButton(String text, BuildContext context, {bool isOutline = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isOutline ? Colors.white : const Color(0xFF00C7B3),
        borderRadius: BorderRadius.circular(8),
        border: isOutline ? Border.all(color: const Color(0xFF00C7B3)) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            text == "Detail" ? Icons.info_outline : (text == "Chat" ? Icons.chat_bubble_outline : Icons.payment),
            size: 14,
            color: isOutline ? const Color(0xFF00C7B3) : Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: isOutline ? const Color(0xFF00C7B3) : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
