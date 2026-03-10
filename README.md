# Goldrush - Goal Tracking & Habit Building App

**Goldrush** là một ứng dụng Productivity cá nhân tập trung vào sự tối giản (Minimalist), hỗ trợ người dùng theo dõi mục tiêu và xây dựng/từ bỏ thói quen một cách hiệu quả nhất mà không bị phân tâm bởi các yếu tố phức tạp (Social, Gamification).

Dưới đây là tài liệu đặc tả các Quy tắc Nghiệp vụ (Business Rules) làm kim chỉ nam cho quá trình phát triển dự án.

## 1. Quản lý Mục tiêu (Goal Management)
- **Tính độc lập:** Mục tiêu và Thói quen hoạt động độc lập, không có sự liên kết ràng buộc với nhau.
- **Thuộc tính cơ bản:** Mỗi Mục tiêu sẽ có Tên, Mô tả, Thời hạn hoàn thành (Deadline) và các cập nhật tiến độ (nếu có chia nhỏ chặng).
- **Vòng đời:**
  - Bắt đầu -> Đang thực hiện -> Hoàn thành.
  - Quá trình theo dõi chủ yếu xoay quanh việc tiến tới đích đến trước Deadline.

## 2. Quản lý Thói quen (Habit Management)
Hỗ trợ cả hai loại Thói quen song song: Xây dựng (Build Habit) và Từ bỏ (Quit Habit).

### a. Thói quen tốt (Build Habit)
- **Check-in:** Ghi nhận thành công bằng cách nhấn xác nhận "Đã làm" (ví dụ: Đã uống đủ nước, đã tập thể dục).
- **Mất chuỗi (Streak):** Nếu qua ngày mới (0:00 sáng hôm sau) mà người dùng không có thao tác check-in.

### b. Thói quen xấu (Quit Habit)
Sử dụng phương pháp **Ghi nhận Chủ động (Cách B)** để nâng cao tính cam kết.
- **Check-in:** Cuối mỗi ngày, người dùng BẮT BUỘC phải mở app và xác nhận "Hôm nay tôi đã làm tốt, không vi phạm".
- **Mất chuỗi (Streak):** 
  - Đứt chuỗi ngay lập tức khi người dùng bấm nút "Tôi đã tái phạm" trong ngày.
  - Đứt chuỗi nếu hết ngày mà người dùng quên/không mở app để xác nhận bản thân không vi phạm.

## 3. Duy trì Chuỗi (Streak) & Chế độ Giải cứu
Để giữ chân người dùng (Retention) và không gây nản chí, hệ thống cung cấp 2 quyền lợi:

- **Check-in trễ (Late Check-in):** 
  - Chỉ cho phép check-in bù lùi lại **tối đa 1 ngày** trong quá khứ.
  - Áp dụng khi người dùng thực tế đã làm thói quen nhưng quên mở app để ghi nhận.
- **Thẻ miễn tử / Nghỉ phép (Skip/Freeze Card):**
  - Cấp định kỳ: **3 thẻ mỗi tháng**.
  - Công dụng: Đóng băng (Freeze) 1 ngày hiện tại hoặc tương lai (nghỉ ốm, du lịch,...). Ngày đó được tính là "Bỏ qua" thay vì "Thất bại", nhờ đó Streak không bị đứt.

## 4. Hệ thống Thông báo (Reminders / Notifications)
Kết hợp cả tính cá nhân hoá và định kỳ tổng hợp của hệ thống:

- **Thông báo cá nhân hoá:** Người dùng chủ động setup khung giờ nhắc nhở riêng cho từng thói quen nhỏ (VD: 14:00 nhắc uống nước).
- **Thông báo Tổng hợp (Digest Notifications):**
  - Hệ thống tự động gửi 2 bản tin thông báo vào đầu ngày (Morning Digest) và cuối ngày (Evening Digest).
  - Nội dung: Sáng (Tổng hợp việc cần làm trong ngày) & Tối (Nhắc nhở hoàn thành các thói quen/việc còn sót lại trước khi qua ngày Mới).
  - **Mặc định:** Sáng 8:00 AM, Tối 9:00 PM.
  - Người dùng có toàn quyền vào màn hình Cài đặt (Settings) để đổi giờ gửi 2 bản tin này cho phù hợp với lịch sinh hoạt cá nhân.

## 5. Xác thực & Quản lý dữ liệu người dùng (Auth & Sync)
- **Cơ chế hoạt động:** 
  - Ứng dụng theo cơ chế Cloud Sync (đồng bộ đám mây), yêu cầu đăng nhập bằng Google/Apple/Email.
  - *Ghi chú giai đoạn đầu (chưa có Backend):* App sẽ được thiết kế với kiến trúc **Offline-first (Local data)**. Người dùng có thể sử dụng bình thường với bộ nhớ cục bộ (SQLite/Hive). Khi hệ thống Backend (NestJS) hoặc Firebase sẵn sàng, app sẽ tự động đồng bộ (sync) phần dữ liệu local này lên server mà không làm gián đoạn trải nghiệm.

## 6. Giao diện (Theme & Appearance)
- **Ngôn ngữ thiết kế:** Tối giản (Minimalist).
- **Font chữ:** Thống nhất sử dụng duy nhất 1 font chữ hiện đại trên toàn app (Ví dụ: Inter hoặc Roboto) để tăng tính đồng bộ.
- **Bảng màu:** Cung cấp sẵn các "Bộ màu theo chủ đề" (Theme Palettes) với tone màu nhẹ nhàng/Pastel cho người dùng thoải mái đổi màu mà không lo làm hỏng UI/UX ban đầu.
- **Chế độ Sáng/Tối:** Hỗ trợ Light/Dark/System Mode.

## 7. Cấu hình Ứng dụng (App Settings/Config)
Hỗ trợ các cấu hình cơ bản ảnh hưởng tới biểu đồ và thống kê:
- **First Day of Week:** Thứ Hai hoặc Chủ Nhật.
- **Định dạng thời gian:** 12h (AM/PM) / 24h.
- **Ngôn ngữ:** Hỗ trợ đa ngôn ngữ (Tiếng Anh, Tiếng Việt).

## 8. Onboarding & Empty State
Trải nghiệm làm quen dành cho người mới:
- **Hướng dẫn nhanh:** 2-3 màn hình Slide (Carousel) mô tả cách app hoạt động khi mở lần đầu.
- **Dữ liệu mồi (Seed Data):** Cơ chế gợi ý và tự động sinh ra sẵn (seed) một số thói quen mẫu phổ biến (VD: Uống nước, Đọc sách) để người dùng có thể test app ngay lập tức mà không cần tự nhập từ đầu.
