import 'package:flutter/material.dart';

// Trang Chi tiết đơn xin nghỉ.
// Hiển thị đầy đủ nội dung + trạng thái, và demo hành động duyệt/không duyệt + phản hồi.

// Widget hiển thị 1 phản hồi demo (avatar + tên + thời gian + nội dung).
class _DemoFeedbackItem extends StatelessWidget {
  final String name;
  final String time;
  final String message;

  const _DemoFeedbackItem({
    required this.name,
    required this.time,
    required this.message,
  });

  // @override: ghi đè (override) hàm build() của StatelessWidget
  // để Flutter biết widget này vẽ UI như thế nào.
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.black,
            child: Text(
              name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : '?',
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(time, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(message, style: const TextStyle(color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrderDetailPage extends StatefulWidget {
  // Ngày tạo đơn
  final String date;
  // Trạng thái hiện tại (Đang chờ duyệt/Đã duyệt/Không duyệt)
  final String status;
  // Màu trạng thái
  final Color statusColor;
  // Số ngày nghỉ người dùng chọn
  final int leaveDays;
  // Nội dung chi tiết đơn
  final String content;

  const OrderDetailPage({
    super.key,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.leaveDays,
    required this.content,
  });

  // @override: ghi đè createState() của StatefulWidget
  // để trả về State quản lý UI + trạng thái cho trang này.
  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  // Trạng thái có thể thay đổi khi bấm Chấp nhận/Không chấp nhận
  late String _status;
  late Color _statusColor;

  // Controller cho input phản hồi (dùng trong bottom sheet)
  final TextEditingController _feedbackController = TextEditingController();

  // @override: ghi đè initState() (vòng đời State)
  // chạy 1 lần khi State được tạo.
  @override
  void initState() {
    super.initState();
    _status = widget.status;
    _statusColor = widget.statusColor;
  }

  // @override: ghi đè dispose() (vòng đời State)
  // chạy khi widget bị huỷ; dùng để dispose controller/stream.
  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _setApproved() {
    // Demo: cập nhật trạng thái tại chỗ
    setState(() {
      _status = 'Đã duyệt';
      _statusColor = Colors.green;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Đã chấp nhận đơn.')));
  }

  void _setRejected() {
    // Demo: cập nhật trạng thái tại chỗ
    setState(() {
      _status = 'Không duyệt';
      _statusColor = Colors.red;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Đã từ chối đơn.')));
  }

  Future<void> _openFeedbackSheet() async {
    // Mở khung nhập phản hồi dạng float (modal bottom sheet)
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
          ),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Nhập phản hồi',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _feedbackController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: InputDecoration(
                    hintText: 'Nhập phản hồi...',
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Demo: validate input và hiển thị SnackBar
                      final feedback = _feedbackController.text.trim();
                      if (feedback.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Vui lòng nhập phản hồi.'),
                          ),
                        );
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đã gửi phản hồi.')),
                      );
                      // Đóng bottom sheet
                      Navigator.of(sheetContext).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Gửi phản hồi'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // @override: ghi đè build() của State
  // chạy mỗi lần setState() để dựng lại UI.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Chi tiết đơn',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.date,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      Icon(Icons.circle, color: _statusColor, size: 10),
                      const SizedBox(width: 6),
                      Text(
                        _status,
                        style: TextStyle(
                          color: _statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text(
                        'Số ngày nghỉ:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 8),
                      Text('${widget.leaveDays} ngày'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Nội dung:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.content,
                    style: const TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _setApproved,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A6A0),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Chấp nhận'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _setRejected,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: const BorderSide(color: Colors.red),
                    ),
                    child: const Text('Không chấp nhận'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Demo phản hồi (2 người):',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 12),
                  _DemoFeedbackItem(
                    name: 'Nguyễn Văn A (Quản lý)',
                    time: '18/12/2025 09:10',
                    message:
                        'Đã xem đơn. Vui lòng bàn giao công việc trước khi nghỉ.',
                  ),
                  SizedBox(height: 10),
                  _DemoFeedbackItem(
                    name: 'Trần Thị B (Nhân sự)',
                    time: '18/12/2025 10:05',
                    message:
                        'Đã ghi nhận. Nhớ cập nhật lịch và bổ sung giấy tờ nếu có.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _openFeedbackSheet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text('Phản hồi'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
