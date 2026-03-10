# Goldrush - Project Roadmap & Progress Report

Tài liệu này tổng hợp các công việc đã hoàn thành và kế hoạch phát triển ứng dụng Goldrush trong các giai đoạn tiếp theo.

## ✅ Giai đoạn 1: Thiết lập nền tảng (Hoàn thành)
- [x] **Cấu trúc dự án:** Khởi tạo cấu trúc thư mục theo chuẩn Clean Architecture (`core`, `data`, `domain`, `presentation`).
- [x] **Quản lý Dependency:** Thay thế Flame game engine bằng các thư viện Productivity (`hive`, `provider`, `google_fonts`, `uuid`, etc.).
- [x] **Hệ thống Design:** 
    - Thiết lập `AppTheme` với 2 chế độ Light/Dark Mode.
    - Sử dụng font chữ hiện đại (Inter).
    - Định nghĩa bảng màu Minimalist.
- [x] **Cơ sở dữ liệu (Local Storage):** 
    - Khởi tạo Hive.
    - Đăng ký TypeAdapters cho thói quen, mục tiêu và cài đặt.

## ✅ Giai đoạn 2: Logic nghiệp vụ & Giao diện Thói quen (Hoàn thành)
- [x] **Mô hình dữ liệu:** Hoàn thiện Model cho `Habit`, `Goal`, `CheckIn`, và `Settings`.
- [x] **Repo Nghiệp vụ:** Triển khai `HabitRepository` với các quy tắc:
    - Tính toán và duy trì chuỗi (Streak).
    - Xử lý "Tái phạm" (Relapse) cho Quit Habit.
    - Cơ chế đóng băng chuỗi (Freeze card).
- [x] **Tính năng Thói quen:**
    - Màn hình danh sách chia nhóm Build/Quit.
    - Check-in nhanh bằng một lần chạm (Quick Check-in).
    - Hộp thoại tạo mới thói quen.
    - Tự động tạo dữ liệu mồi (Seed data) cho trải nghiệm lần đầu.
- [x] **Triển khai & Debug:**
    - Cấu hình Entitlements macOS (Network access).
    - Cập nhật Bundle Identifier (`com.phamhungdung.goldrush`) để chạy được trên iOS/Android thật.

## ✅ Giai đoạn 3: Quản lý Mục tiêu (Hoàn thành)
- [x] **Mô hình Goal:** Triển khai `GoalRepository` để quản lý CRUD cho mục tiêu.
- [x] **Giao diện Tab Goals:** 
    - Hiển thị mục tiêu dạng thẻ (Cards) với thanh tiến độ (Progress bar).
    - Hiển thị ngày đếm ngược (Countdown) tới Deadline.
    - Cho phép cập nhật tiến độ trực tiếp bằng Slider.
- [x] **Màn hình chi tiết Goal:** Tích hợp logic tự động đánh dấu hoàn thành khi tiến độ đạt 100%.

## ✅ Giai đoạn 4: Thống kê & Lịch sử (Hoàn thành)
- [x] **Tab Stats:**
    - Lịch (Calendar view) đánh dấu các ngày "Perfect Days".
    - Biểu đồ độ tuân thủ (Consistency chart) 7 ngày gần nhất.
- [x] **Giao diện:** Trực quan hóa dữ liệu bằng `table_calendar` và `fl_chart`.

## ✅ Giai đoạn 5: Tính năng Nâng cao & Cài đặt (Hoàn thành)
- [x] **Settings Screen:** Quản lý giao diện Mirror Dark/Light Mode.
- [x] **Thông báo:** Thiết lập thời gian Morning/Evening Digest.
- [x] **Dữ liệu:** Hiển thị số lượng thẻ Freeze Card hiện có.
- [x] **Điều hướng:** Hoàn thiện thanh điều hướng 4 Tab (Habits, Goals, Stats, Settings).

## 🏁 Tổng kết dự án Goldrush
Ứng dụng đã đạt đến trạng thái **Production-Ready** cơ bản với đầy đủ các luồng nghiệp vụ chính. Bạn có thể sử dụng App để theo dõi thói quen và mục tiêu hàng ngày trên iPhone.

---
*Cập nhật lần cuối: 03/03/2026*
