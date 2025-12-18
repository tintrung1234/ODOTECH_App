import 'package:flutter/material.dart';

import 'order_detail_page.dart';

// Trang danh sách đơn xin nghỉ.
// Mỗi card có thể bấm để vào trang chi tiết đơn.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.center,
          child: Text(
            "Tất cả đơn",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        titleSpacing: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5F5F5),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Đơn 1 (demo dữ liệu)
          OrderCard(
            date: "17/12/2025",
            status: "Đang chờ duyệt",
            statusColor: Colors.orange,
            badge: 2,
            leaveDays: 2,
            content:
                "Xin nghỉ phép 2 ngày (18/12 - 19/12) do việc gia đình. Mong được phê duyệt. Mong được phê duyệt. Mong được phê duyệt. Mong được phê duyệt. Mong được phê duyệt.",
            onTap: () {
              // Bấm card -> mở trang chi tiết đơn
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const OrderDetailPage(
                    date: "17/12/2025",
                    status: "Đang chờ duyệt",
                    statusColor: Colors.orange,
                    leaveDays: 2,
                    content:
                        "Xin nghỉ phép 2 ngày (18/12 - 19/12) do việc gia đình. Mong được phê duyệt.",
                  ),
                ),
              );
            },
          ),

          // Đơn 2 (demo dữ liệu)
          OrderCard(
            date: "7/12/2025",
            status: "Đã duyệt",
            statusColor: Colors.green,
            leaveDays: 1,
            content: "Xin nghỉ 1 ngày do khám bệnh.",
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const OrderDetailPage(
                    date: "7/12/2025",
                    status: "Đã duyệt",
                    statusColor: Colors.green,
                    leaveDays: 1,
                    content: "Xin nghỉ 1 ngày do khám bệnh.",
                  ),
                ),
              );
            },
          ),

          // Đơn 3 (demo dữ liệu)
          OrderCard(
            date: "7/10/2025",
            status: "Không duyệt",
            statusColor: Colors.red,
            leaveDays: 1,
            content: "Xin nghỉ phép đột xuất.",
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const OrderDetailPage(
                    date: "7/10/2025",
                    status: "Không duyệt",
                    statusColor: Colors.red,
                    leaveDays: 1,
                    content: "Xin nghỉ phép đột xuất.",
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Widget card hiển thị tóm tắt 1 đơn xin nghỉ.
// onTap được truyền vào để xử lý điều hướng (hoặc hành động khác).
class OrderCard extends StatelessWidget {
  final String date;
  final String status;
  final Color statusColor;
  final int? badge;
  // Số ngày nghỉ của đơn (hiện đang dùng ở trang chi tiết)
  final int leaveDays;
  // Nội dung đơn (hiển thị rút gọn trong card)
  final String content;
  // Callback khi bấm vào card
  final VoidCallback? onTap;

  const OrderCard({
    super.key,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.leaveDays,
    required this.content,
    this.badge,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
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
                    date,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  if (badge != null)
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        badge.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 8),

              const Text(
                "Nội dung:",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 2),

              Text(
                content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 10),

              Text(
                "Số ngày nghỉ: $leaveDays ngày",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF00A6A0),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Icon(Icons.circle, color: statusColor, size: 10),
                  const SizedBox(width: 6),
                  Text(status, style: TextStyle(color: statusColor)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
