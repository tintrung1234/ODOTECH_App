import 'package:flutter/material.dart';

import 'employee_models.dart';
import 'employee_requests_page.dart';

// Trang Quản lý nhân viên.
// - Thêm nhân viên (tên + số ngày nghỉ còn lại)
// - Xoá nhân viên
// - Bấm vào card nhân viên -> xem danh sách đơn của nhân viên đó
class EmployeeManagementPage extends StatefulWidget {
  const EmployeeManagementPage({super.key});

  @override
  State<EmployeeManagementPage> createState() => _EmployeeManagementPageState();
}

class _EmployeeManagementPageState extends State<EmployeeManagementPage> {
  // Input thêm nhân viên.
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _remainingDaysController =
      TextEditingController();

  // Danh sách nhân viên (demo in-memory).
  final List<Employee> _employees = <Employee>[];

  // Tạo dữ liệu đơn demo cho mỗi nhân viên.
  List<LeaveRequest> _createDemoRequests(String employeeName) {
    return <LeaveRequest>[
      LeaveRequest(
        date: '17/12/2025',
        status: LeaveRequestStatus.pending,
        leaveDays: 2,
        content:
            'Xin nghỉ phép 2 ngày (18/12 - 19/12) do việc gia đình. Mong được phê duyệt.',
      ),
      LeaveRequest(
        date: '7/12/2025',
        status: LeaveRequestStatus.approved,
        leaveDays: 1,
        content: 'Xin nghỉ 1 ngày do khám bệnh.',
      ),
      LeaveRequest(
        date: '7/10/2025',
        status: LeaveRequestStatus.deny,
        leaveDays: 1,
        content: 'Xin nghỉ phép đột xuất.',
      ),
    ];
  }

  void _addEmployee() {
    // Validate + parse số ngày.
    final String name = _nameController.text.trim();
    final String remainingText = _remainingDaysController.text.trim();
    final int? remainingDays = int.tryParse(remainingText);

    if (name.isEmpty || remainingDays == null) return;

    setState(() {
      _employees.add(
        Employee(
          name: name,
          remainingLeaveDays: remainingDays,
          requests: _createDemoRequests(name),
        ),
      );
      _nameController.clear();
      _remainingDaysController.clear();
    });
  }

  void _deleteEmployee(int index) {
    setState(() {
      _employees.removeAt(index);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _remainingDaysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.center,
          child: Text(
            'Nhân viên',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        titleSpacing: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Form thêm nhân viên.
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Tên nhân viên',
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Color(0xFF00A6A0),
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _remainingDaysController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _addEmployee(),
                        decoration: InputDecoration(
                          hintText: 'Số ngày nghỉ của nhân viên',
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFF00A6A0),
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00A6A0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: _addEmployee,
                        child: const Text(
                          'Thêm',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Danh sách nhân viên.
          Expanded(
            child: _employees.isEmpty
                ? const Center(
                    child: Text(
                      'Chưa có nhân viên',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: _employees.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final Employee employee = _employees[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              // Mở trang danh sách đơn theo nhân viên.
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      EmployeeRequestsPage(employee: employee),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              child: Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 18,
                                    backgroundColor: Color(0xFF00A6A0),
                                    child: Icon(
                                      Icons.person,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          employee.name,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Còn lại: ${employee.remainingLeaveDays} ngày',
                                          style: const TextStyle(
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    // Xoá nhân viên khỏi danh sách.
                                    onPressed: () => _deleteEmployee(index),
                                    icon: const Icon(Icons.delete_outline),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
