import 'package:flutter/material.dart';

/// Một Header Widget tuỳ biến có thể tái sử dụng (Reusable Widget).
/// Hỗ trợ truyền vào title, ảnh nền và xử lý action khi click nút Search.
class CustomHeader extends StatelessWidget {
  final String title;
  final String backgroundPath;
  final VoidCallback? onSearchPressed;

  const CustomHeader({
    super.key, 
    required this.title,
    // Nhận đường dẫn ảnh từ ngoài vào để tái sử dụng
    this.backgroundPath = 'assets/images/hoguom.png',
    this.onSearchPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Lấy chiều cao của Notch/Status bar tĩnh để không bị lẹm UI
    final topPadding = MediaQuery.paddingOf(context).top;

    return Stack(
      children: [
        ClipPath(
          clipper: HeaderClipper(),
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(backgroundPath),
                fit: BoxFit.cover,
                colorFilter: const ColorFilter.mode(Colors.black26, BlendMode.darken),
              ),
            ),
          ),
        ),
        Positioned(
          top: topPadding > 0 ? topPadding + 10 : 50, // Tránh bị đè bởi tai thỏ iOS/Android
          left: 20,
          right: 20,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Thay CircleAvatar bằng IconButton để add action
              Container(
                decoration: const BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.search, color: Colors.white),
                  onPressed: onSearchPressed,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 40);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
