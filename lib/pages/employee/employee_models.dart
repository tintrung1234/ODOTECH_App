import 'package:flutter/material.dart';

// Model đơn xin nghỉ & nhân viên dùng cho các trang Nhân viên.
// Hiện tại là demo in-memory (chưa nối API/DB).
enum LeaveRequestStatus { pending, approved, deny }

// Một đơn xin nghỉ.
class LeaveRequest {
  final String date;
  final LeaveRequestStatus status;
  final int leaveDays;
  final String content;

  const LeaveRequest({
    required this.date,
    required this.status,
    required this.leaveDays,
    required this.content,
  });

  String get statusLabel {
    return switch (status) {
      LeaveRequestStatus.pending => 'Đang chờ duyệt',
      LeaveRequestStatus.approved => 'Đã duyệt',
      LeaveRequestStatus.deny => 'Không duyệt',
    };
  }

  // "Đã xử lý" = không còn ở trạng thái pending.
  bool get isProcessed {
    return status != LeaveRequestStatus.pending;
  }

  // Màu hiển thị theo trạng thái.
  Color get statusColor {
    return switch (status) {
      LeaveRequestStatus.pending => Colors.orange,
      LeaveRequestStatus.approved => Colors.green,
      LeaveRequestStatus.deny => Colors.red,
    };
  }
}

// Thông tin nhân viên.
class Employee {
  final String name;
  final int remainingLeaveDays;
  final List<LeaveRequest> requests;

  const Employee({
    required this.name,
    required this.remainingLeaveDays,
    required this.requests,
  });
}
