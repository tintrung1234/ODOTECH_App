import 'package:flutter/material.dart';

import '../home/order_detail_page.dart';
import 'employee_models.dart';

// Trang danh sách đơn theo từng nhân viên.
// - Đơn chưa xử lý: pending
// - Đơn đã xử lý: approved + deny
// Bấm vào một đơn sẽ mở trang Chi tiết đơn.
class EmployeeRequestsPage extends StatelessWidget {
  final Employee employee;

  const EmployeeRequestsPage({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    // Phân loại đơn theo trạng thái.
    final List<LeaveRequest> pending = employee.requests
        .where((r) => r.status == LeaveRequestStatus.pending)
        .toList();
    final List<LeaveRequest> processed = employee.requests
        .where((r) => r.isProcessed)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          employee.name,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Nhóm 1: Chưa xử lý.
          _Section(
            title: 'Đơn chưa xử lý',
            requests: pending,
            emptyText: 'Không có đơn chưa xử lý',
          ),
          const SizedBox(height: 16),
          // Nhóm 2: Đã xử lý (chấp nhận + không chấp nhận).
          _Section(
            title: 'Đơn đã xử lý',
            requests: processed,
            emptyText: 'Không có đơn đã xử lý',
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<LeaveRequest> requests;
  final String emptyText;

  const _Section({
    required this.title,
    required this.requests,
    required this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 10),
        if (requests.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(emptyText, style: const TextStyle(color: Colors.grey)),
          )
        else
          ...requests.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _LeaveRequestCard(
                request: r,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OrderDetailPage(
                        date: r.date,
                        status: r.statusLabel,
                        statusColor: r.statusColor,
                        leaveDays: r.leaveDays,
                        content: r.content,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _LeaveRequestCard extends StatelessWidget {
  final LeaveRequest request;
  final VoidCallback onTap;

  const _LeaveRequestCard({required this.request, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Card đơn: hiển thị ngày + trạng thái + nội dung rút gọn + số ngày nghỉ.
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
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
                    request.date,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(Icons.circle, color: request.statusColor, size: 10),
                      const SizedBox(width: 6),
                      Text(
                        request.statusLabel,
                        style: TextStyle(color: request.statusColor),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Nội dung:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                request.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 10),
              Text(
                'Số ngày nghỉ: ${request.leaveDays}',
                style: const TextStyle(color: Color(0xFF00A6A0)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
