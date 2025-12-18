import 'package:flutter/material.dart';

enum LeaveRequestStatus { pending, approved, deny }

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

  bool get isProcessed {
    return status != LeaveRequestStatus.pending;
  }

  Color get statusColor {
    return switch (status) {
      LeaveRequestStatus.pending => Colors.orange,
      LeaveRequestStatus.approved => Colors.green,
      LeaveRequestStatus.deny => Colors.red,
    };
  }
}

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
