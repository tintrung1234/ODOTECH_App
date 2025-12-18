import 'package:flutter/material.dart';

import '../pages/login/login.dart';

// Widget gốc của ứng dụng.
// Nơi cấu hình MaterialApp: title, theme, màn hình khởi đầu.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Tên ứng dụng (hiển thị ở một số nơi như task switcher).
      title: 'Flutter Demo',
      theme: ThemeData(
        // Theme demo; có thể thay bằng colorScheme/typography của dự án.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Màn hình khởi đầu: Login.
      // Sau khi đăng nhập thành công sẽ chuyển sang MainLayout.
      home: LoginPage(),
    );
  }
}
