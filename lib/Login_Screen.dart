import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildLoginForm(),
          ],
        ),
      ),
    );
  }

  // Header màu xanh + ảnh
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: const BoxDecoration(
        color: Color(0xFF00CDB4),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(80),
        ),
      ),
      child: Center(
        child: Image.asset(
          'assets/images/Vector.png',
          height: 120,
        ),
      ),
    );
  }

  // Form đăng nhập
  Widget _buildLoginForm() {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sign In',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),

          const TextField(
            decoration: InputDecoration(
              labelText: "Email",
              hintText: "example@gmail.com",
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
            ),
          ),

          const SizedBox(height: 20), // Thêm khoảng cách giữa 2 ô nhập

          const TextField(
            obscureText: true, // ẩn mật khẩu
            decoration: InputDecoration(
              labelText: "Password",
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
            ),
          ),

          const SizedBox(height: 40), // Khoảng cách trước nút Sign In

          // Nút Sign In đã được đưa vào bên trong Column
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                // Xử lý đăng nhập tại đây
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00CDB4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              child: const Text(
                "Sign In",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}