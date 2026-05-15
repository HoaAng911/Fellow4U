import 'package:flutter/material.dart';
import '../models/trip_model.dart';

/// Màn hình luồng Thanh toán (Payment Flow). 
/// Sinh viên lưu ý: Sử dụng StatefulWidget vì màn hình này có trạng thái nội bộ (_currentStep) cần thay đổi liên tục.
class PaymentFlowScreen extends StatefulWidget {
  final Trip trip;

  const PaymentFlowScreen({super.key, required this.trip});

  @override
  State<PaymentFlowScreen> createState() => _PaymentFlowScreenState();
}

class _PaymentFlowScreenState extends State<PaymentFlowScreen> {
  // Biến lưu trữ bước hiện tại của luồng (1 = Chọn thẻ, 2 = Xem lại hoá đơn)
  int _currentStep = 1; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Payment",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Widget vẽ thanh tiến độ (Stepper) ở trên cùng
          _buildStepper(),
          // Expanded lấp phàn còn trống trên màn hình, thay đổi form tuỳ biến _currentStep
          Expanded(
            child: _currentStep == 1 ? _buildPaymentMethod() : _buildPreviewCheckout(),
          ),
          // Nút bấm xác nhận luôn ở dưới cùng
          _buildBottomButton(),
        ],
      ),
    );
  }

  /// Vẽ thanh tiến độ của UI (Bước 1 -> Bước 2)
  Widget _buildStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStepCircle(1, active: true),
              Container(
                width: 100,
                height: 1,
                color: _currentStep == 2 ? const Color(0xFF00C7B3) : Colors.grey[300],
                margin: const EdgeInsets.symmetric(horizontal: 8),
              ),
              _buildStepCircle(2, active: _currentStep == 2),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            // Canh đều label của các steps
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Payment Method",
                style: TextStyle(
                  color: const Color(0xFF00C7B3),
                  fontSize: 12,
                  fontWeight: _currentStep == 1 ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 40),
              Text(
                "Preview & Check out",
                style: TextStyle(
                  color: _currentStep == 2 ? const Color(0xFF00C7B3) : Colors.grey,
                  fontSize: 12,
                  fontWeight: _currentStep == 2 ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Tạo điểm tròn chỉ báo tiến độ bước (Active / Inactive)
  Widget _buildStepCircle(int step, {required bool active}) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? const Color(0xFF00C7B3) : Colors.grey[300],
      ),
    );
  }

  /// Giao diện BƯỚC 1: Nhập thông tin thẻ
  Widget _buildPaymentMethod() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.credit_card, color: Colors.black54),
              SizedBox(width: 10),
              Text(
                "Card Information",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _buildTextField("Card Holder's Name", "Card Holder's Name"),
          const SizedBox(height: 20),
          _buildTextField("Card Number", "0000 0000 0000 0000"),
          const SizedBox(height: 20),
          Row(
            children: [
               // Expanded dùng để chia đều không gian khi 2 input nằm ngang
              Expanded(child: _buildTextField("Expiration Date", "mm/yy")),
              const SizedBox(width: 20),
              Expanded(child: _buildTextField("CVV", "***")),
            ],
          ),
        ],
      ),
    );
  }

  /// Widget tái cấu trúc (Reusable) để hiển thị ô nhập (TextField)
  /// Tránh việc phải lặp lại code InputDecoration 4 lần.
  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400]),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFF00C7B3)),
            ),
          ),
        ),
      ],
    );
  }

  /// Giao diện BƯỚC 2: Hóa đơn xem trước (Preview)
  Widget _buildPreviewCheckout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thẻ Card Invoice chứa Hình ảnh và thông tin User
          Container(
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
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.asset(
                        widget.trip.imageUrl,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      left: 10,
                      child: Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            widget.trip.location,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: CircleAvatar(
                        radius: 25,
                        backgroundImage: AssetImage(widget.trip.guideImageUrl),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF00C7B3), width: 2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                // Các row thông tin Detail
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildPreviewRow("Date", widget.trip.date),
                      _buildPreviewRow("Time", widget.trip.time),
                      _buildPreviewRow("Guide", widget.trip.guideName),
                      _buildPreviewRow("Number of Travelers", "${widget.trip.travelersCount ?? 0}"),
                      const SizedBox(height: 10),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Attractions", style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 8),
                      // Tối ưu render danh sách mảng (Chỉ lấy tối đa 3 item để tránh tràn UI)
                      Row(
                        children: (widget.trip.attractions ?? []).take(3).map((a) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildSmallTag(a),
                        )).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const Divider(),
          const SizedBox(height: 10),
          // Phần tổng tiền Bill
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               const Text("Total", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text(
                widget.trip.fee ?? r"$20.00",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF00C7B3)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("50% payment", style: TextStyle(color: Colors.grey)),
              Text(
                r"$10.00", // Logic chỗ này sinh viên tự sửa nếu tính phần trăm từ "Total" thực tế
                style: TextStyle(color: Color(0xFF00C7B3), fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            "(You just need to pay upfront 50%)",
            style: TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  /// Tái cấu trúc Widget hàng ngang để hiển thị chi tiết hoá đơn
  Widget _buildPreviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  /// Tạo Pill Box (Tag) để render mảng Text trong UI
  Widget _buildSmallTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on, color: Color(0xFF00C7B3), size: 10),
          const SizedBox(width: 2),
          Text(label, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  /// Nút bấm điều hướng logic
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ElevatedButton(
        onPressed: () {
          // Xử lý chuyển step thay vì push qua 1 trang hoàn toàn mới
          if (_currentStep == 1) {
            setState(() {
              _currentStep = 2; // Chuyển sang xem hoá đơn
            });
          } else {
            // Khi nhấn nút 'Checkout', Đóng màn hình thanh toán
            Navigator.pop(context);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00C7B3),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          _currentStep == 1 ? "NEXT" : "CHECK OUT",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
