import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Trang Soạn đơn xin nghỉ.
// - Nhập nội dung
// - Chọn khoảng ngày nghỉ (DateRangePicker)
// - Hiển thị số ngày nghỉ và demo hành động "Gửi"
class CreateOrderPage extends StatefulWidget {
  const CreateOrderPage({super.key});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  // Nội dung đơn xin nghỉ.
  final TextEditingController _contentController = TextEditingController();

  // Khoảng ngày nghỉ người dùng chọn.
  DateTimeRange? _selectedRange;

  // Tổng số ngày nghỉ (tính cả ngày bắt đầu và kết thúc).
  int get totalDays {
    if (_selectedRange == null) return 0;
    return _selectedRange!.end.difference(_selectedRange!.start).inDays + 1;
  }

  // Format ngày hiển thị theo dd/MM/yyyy.
  String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  // Mở DateRangePicker để chọn thời gian nghỉ.
  Future<void> _pickDateRange() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2025),
      lastDate: DateTime(2026),
      initialDateRange: _selectedRange,
    );

    if (picked != null) {
      setState(() {
        _selectedRange = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.center,
          child: Text(
            "Soạn đơn",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nội dung
            const Text(
              "Nội dung",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _contentController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Nhập nội dung của bạn...",

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.grey, width: 1),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xFF00A6A0),
                    width: 2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Thời gian nghỉ phép
            const Text(
              "Thời gian nghỉ phép",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            InkWell(
              onTap: _pickDateRange,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined),
                    const SizedBox(width: 10),
                    Text(
                      _selectedRange == null
                          ? "Chọn khoảng ngày"
                          : "${formatDate(_selectedRange!.start)} - ${formatDate(_selectedRange!.end)}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Hiển thị kết quả
            if (_selectedRange != null)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Từ ngày: ${formatDate(_selectedRange!.start)}"),
                    Text("Đến ngày: ${formatDate(_selectedRange!.end)}"),
                    const SizedBox(height: 6),
                    Text(
                      "Số ngày nghỉ: $totalDays ngày",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00A6A0),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 30),

            // Button Gửi
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A6A0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  // Validate tối thiểu: phải có nội dung và đã chọn ngày.
                  if (_selectedRange == null ||
                      _contentController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Vui lòng nhập nội dung và chọn ngày"),
                      ),
                    );
                    return;
                  }

                  // Demo: log ra console.
                  print("Nội dung: ${_contentController.text}");
                  print("Từ ngày: ${formatDate(_selectedRange!.start)}");
                  print("Đến ngày: ${formatDate(_selectedRange!.end)}");
                  print("Số ngày nghỉ: $totalDays");
                },
                child: const Text(
                  "Gửi",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
