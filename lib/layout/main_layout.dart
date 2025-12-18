import 'package:flutter/material.dart';
import '../pages/home/home_page.dart';
import '../pages/create_order/create_order.dart';
import '../pages/employee/employee_management.dart';

// Layout chính của app, dùng BottomNavigationBar để chuyển tab.
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  // Index tab hiện tại (đang active).
  int _currentIndex = 0;

  // Danh sách màn hình tương ứng với từng tab.
  // Lưu ý: thứ tự trong list phải khớp với thứ tự items của BottomNavigationBar.
  final List<Widget> _pages = const [
    HomePage(),
    EmployeeManagementPage(),
    CreateOrderPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Hiển thị trang theo tab đang chọn.
      body: _pages[_currentIndex],

      // Custom style: nền nhạt + viền bo góc màu xanh như hình.
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(18),
              border: const Border(
                top: BorderSide(color: Color(0xFF00A6A0), width: 1),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Theme(
                data: Theme.of(context).copyWith(
                  splashFactory: NoSplash.splashFactory,
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  indicatorColor: Colors.transparent,
                ),
                child: BottomNavigationBar(
                  currentIndex: _currentIndex,
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  enableFeedback: false,
                  selectedItemColor: const Color(0xFF00A6A0),
                  unselectedItemColor: const Color.fromARGB(153, 84, 84, 84),
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  // Khi bấm vào một tab, cập nhật index và rebuild để đổi trang.
                  onTap: (index) {
                    setState(() => _currentIndex = index);
                  },
                  items: const [
                    // Tab 0: Trang chủ
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_outlined),
                      label: '',
                    ),
                    // Tab 1:
                    BottomNavigationBarItem(
                      icon: Icon(Icons.emoji_people),
                      label: '',
                    ),
                    // Tab 2: Soạn đơn
                    BottomNavigationBarItem(
                      icon: Icon(Icons.add_circle, size: 38),
                      label: '',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
