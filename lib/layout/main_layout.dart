import 'package:flutter/material.dart';
import '../pages/home/home_page.dart';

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
    Center(child: Text("Trang chủ")),
    Center(child: Text("Lịch sử")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Hiển thị trang theo tab đang chọn.
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00A6A0),
        unselectedItemColor: Colors.grey,
        // Khi bấm vào một tab, cập nhật index và rebuild để đổi trang.
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          // Tab 0: Danh sách đơn
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          // Tab 1: Trang chủ (demo)
          BottomNavigationBarItem(icon: Icon(Icons.emoji_people), label: ''),
          // Tab 2: Lịch sử (demo)
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 38),
            label: '',
          ),
        ],
      ),
    );
  }
}
