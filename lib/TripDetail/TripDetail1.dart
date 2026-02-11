import 'package:flutter/material.dart';

class TripDetail1 extends StatelessWidget {
  const TripDetail1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          "Trip Detail",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            // --- BẮT ĐẦU CÁC PHẦN TRONG COLUMN ---
            children: [
              // 1. Ảnh và Avatar (Stack)
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(
                        16,
                      ), // Đồng bộ bo góc với Container cha
                    ),
                    child: Image.network(
                      'https://th.bing.com/th/id/R.51b88575889634b44d49a9fe801bb81d?rik=dUDMTCNqXOhsBw&pid=ImgRaw&r=0',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Row(
                      children: const [
                        Icon(Icons.location_on, color: Colors.white, size: 18),
                        Text(
                          "Danang, Vietnam",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Positioned(
                    bottom: -30,
                    right: 20,
                    child: CircleAvatar(
                      radius: 42,
                      backgroundColor: Colors.tealAccent,
                      child: CircleAvatar(
                        radius: 38,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=32', // Link cũ của bạn có thể hết hạn, mình dùng link placeholder
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // 2. Thông tin chi tiết (Padding bao quanh)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow("Date", "Feb 2, 2020"),
                    _buildInfoRow("Time", "8:00AM - 10:00AM"),
                    _buildInfoRow(
                      "Guide",
                      "Emmy",
                      valueColor: const Color(0xFF26C6DA),
                    ),
                    _buildInfoRow("Number of Travelers", "2"),
                    const SizedBox(height: 15),
                    const Text(
                      "Attractions",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // 3. Các địa điểm (Wrap)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildChip("Ho Guom"),
                        _buildChip("Ho Hoan Kiem"),
                        _buildChip("Pho 12 Pho Kim Ma"),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // 4. Giá tiền
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Fee",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "\$20.00",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF26C6DA),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),

              // 5. Nút Mark Finished (Nằm trong Column nhưng tách biệt bởi border)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.check, color: Colors.black),
                    label: const Text(
                      "Mark Finished",
                      style: TextStyle(color: Colors.black),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                  ),
                ),
              ),
            ], // Kết thúc Column children
          ),
        ),
      ),
    );
  }



  Widget _buildInfoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, size: 16, color: Color(0xFF26C6DA)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
