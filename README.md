# App Xin Nghỉ Phép

Ứng dụng Flutter demo cho quy trình **xin nghỉ phép**: xem danh sách đơn, xem chi tiết đơn, duyệt/từ chối và gửi phản hồi.

## Tính năng

- **Danh sách đơn**: hiển thị các đơn (ngày tạo, trạng thái, nội dung rút gọn, badge).
- **Chi tiết đơn**: hiển thị đầy đủ nội dung + **số ngày nghỉ**.
- **Duyệt / Không duyệt**: cập nhật trạng thái ngay trên UI.
- **Phản hồi**: bấm nút để mở **khung nhập phản hồi dạng float** (modal bottom sheet) và gửi phản hồi.
- **Demo phản hồi**: hiển thị ví dụ 2 người phản hồi.

## Công nghệ

- Flutter (Dart SDK theo `pubspec.yaml`)
- Material UI
- `flutter_native_splash` (splash screen)

## Cấu trúc thư mục chính

- `lib/main.dart`: entrypoint
- `lib/app/app.dart`: cấu hình `MaterialApp`
- `lib/layout/main_layout.dart`: layout chính (bottom navigation)
- `lib/pages/home/home_page.dart`: trang danh sách đơn
- `lib/pages/home/order_detail_page.dart`: trang chi tiết đơn + phản hồi float
- `lib/pages/login/`: trang đăng nhập (đang được set làm `home:`)

## Chạy dự án

### 1) Cài đặt

- Cài Flutter SDK
- Kiểm tra môi trường:

```bash
flutter doctor
```

### 2) Cài dependencies

```bash
flutter pub get
```

### 3) Chạy app

Chạy trên thiết bị/giả lập đang kết nối:

```bash
flutter run
```

Nếu chạy web (tuỳ cấu hình môi trường):

```bash
flutter run -d chrome
```

## Build

Android APK:

```bash
flutter build apk
```

Windows:

```bash
flutter build windows
```

## Ghi chú

- Hiện tại `MaterialApp(home: LoginPage())` nằm ở `lib/app/app.dart`. Nếu muốn vào thẳng layout chính để test nhanh, có thể đổi `home:` sang `MainLayout()`.
- Phần duyệt/từ chối/phản hồi hiện đang là demo UI (chưa nối API/backend).
