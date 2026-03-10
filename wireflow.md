# Goldrush - Wireflow (Luồng màn hình)

Dựa trên các quy tắc nghiệp vụ (Business Rules) tối giản, dưới đây là hệ thống luồng màn hình cốt lõi của ứng dụng Goldrush.

```mermaid
graph TD
    %% Khởi động & Nhập môn
    A[Màn hình Splash/Logo] --> B{Đã đăng nhập / Có data?}
    B -- Lần đầu mở app --> C[Màn hình Onboarding 1, 2, 3]
    C --> D[Màn hình Chọn dữ liệu mồi <br> Chọn thói quen mẫu]
    D --> E[Màn hình Đăng nhập/Đăng ký]
    B -- Đã có data --> F[Màn hình Chính - Dashboard]
    E --> F

    %% Màn hình Chính (Bottom Navigation)
    F --> |Tab 1| F1[TAB HABITS <br> Check-in Thói quen]
    F --> |Tab 2| F2[TAB GOALS <br> Quản lý Mục tiêu]
    F --> |Tab 3| F3[TAB STATS <br> Lịch sử & Thống kê]
    F --> |Tab 4| F4[TAB SETTINGS <br> Cấu hình & Tài khoản]

    %% Luồng: TAB HABITS
    F1 -.-> H1(Vuốt/Nhấn Hành động:<br> - Check-in nhanh<br> - Cảnh báo tái phạm Quit Habit)
    F1 --> H2[Màn hình Chi tiết Thói quen <br> Lịch sử, Lịch (Calendar), Tuỳ chỉnh]
    F1 --> H3[Màn hình Tạo mới/Chỉnh sửa Thói quen]
    H2 --> H4[Tính năng Dùng Thẻ Miễn Tử / Late Check-in]

    %% Luồng: TAB GOALS
    F2 --> G1[Danh sách Mục tiêu <br> Đang chạy / Đã xong]
    F2 --> G2[Màn hình Chi tiết Mục tiêu <br> Cập nhật Progress, Hoàn thành]
    F2 --> G3[Màn hình Tạo mới/Chỉnh sửa Mục tiêu]

    %% Luồng: TAB STATS 
    F3 --> ST1[Dashboard Tổng quan <br> Lịch tháng Perfect Days, Consistency]
    F3 --> ST2[Danh sách Hoạt động/Timeline nhật ký]

    %% Luồng: TAB SETTINGS
    F4 --> S1[Cài đặt Giao diện <br> Bộ màu, Sáng/Tối]
    F4 --> S2[Cài đặt Thông báo <br> Sáng/Tối Digest, Nhắc nhở]
    F4 --> S3[Cài đặt Hệ thống <br> Đổi Start Time (Ví dụ 04:00 AM)]
    F4 --> S4[Quản lý Tài khoản <br> Sync data, Đăng xuất]
```

## Các Màn hình Cụ thể & Tính năng (Wireframe Breakdown)

### 1. Luồng Onboarding & Auth
- **Onboarding:** Slideshow giải thích concept của App (Vuốt trái/phải). Ở bước cuối cho phép người dùng tick nhanh vài thói quen để làm "dữ liệu mồi" (VD: Chạy bộ, Đọc sách 15 phút, Hạn chế trà sữa).
- **Auth:** Nút "Tiếp tục với Google/Apple" ở giao diện tối giản. Có tuỳ chọn "Bo qua, dùng cục bộ" (Skip, use offline) giúp giảm rào cản tham gia.

### 2. Tab: Habits (Màn hình Chính khi mở app)
Đây là màn hình người dùng tương tác nhiều nhất mỗi ngày.
- **Tiêu đề (Header):** Có thể là lời chào (Good morning), hiển thị ngắn gọn thông tin "Hôm nay bạn cần hoàn thành X thói quen, được phép bỏ lỡ 0".
- **Danh sách (List):** Chia thành 2 nhóm (nếu có): Thói quen tốt (Build) và Thói quen xấu (Quit).
- **Tương tác (Interaction):**
  - **Check-in nhanh:** Nhấn trực tiếp trên List để đánh dấu hoàn thành (có Micro-animation - pháo hoa nhỏ, rung Haptic, hiển thị thông báo thay đổi Streak & Thẻ mạng).
  - Đối với *Quit Habit*: Buộc phải hiển thị cảnh báo nhỏ "Bạn có chắc chắn vừa vi phạm không?" nếu họ lỡ bấm vào nút "Tái phạm" (nếu xác nhận sẽ trừ Streak). Cuối ngày (khi mở app) phải nhắc họ bấm "Tôi đã vượt qua hôm nay".
  - **Check-in muộn (Late Check-in):** Nhấn vào Chi tiết Thói quen -> Chọn ngày quá khứ trên Lịch -> Hệ thống hỏi có xác nhận dùng Thẻ Miễn Tử để cứu Streak không.
- **Floating Action Button (FAB):** Dấu `+` to ở góc để "Tạo Thói quen mới".

### 3. Tab: Goals (Mục tiêu)
- **Danh sách Goal:** Hiển thị dạng thẻ (Cards). Cada card có Tên mục tiêu, Ngày Deadline (hoặc đếm ngược "Còn 15 ngày"), Thanh Progress Bar mô phỏng.
- **Tương tác:** Nhấn vào Card sẽ chuyển sang trang Chi tiết Mục tiêu, có thể viết thêm ghi chú, cập nhật % tiến độ cho quá trình.

### 4. Tab: Stats & History (Thống kê & Lịch sử)
Vì App đề cao sự đơn giản, Stats sẽ tập trung vào sự trực quan:
- Lịch nguyên tháng có các chấm màu biểu thị ngày nào Perfect (hoàn thành hết mọi Habit).
- Biểu đồ "Độ tuân thủ" (Consistency).
- Streak dài nhất của các thói quen tiêu biểu.
- Danh sách Hoạt động (Timeline): Hiển thị dòng thời gian các lần Check-in, hoàn thành Goal, dùng Thẻ mạng.

### 5. Tab: Settings (Cài đặt)
- Thẻ đổi Theme (Theme Palette Picker).
- Cài đặt giờ Morning Digest & Evening Digest.
- Cài đặt Hệ thống: Điểm bắt đầu ngày mới (Start Time, mặc định 00:00, cho phép đổi sang 04:00 AM).
- Backup & Đồng bộ hóa.

---
**Nhận xét về luồng này:**
Luồng này bám chặt theo yếu tố "Tối giản" mà bạn yêu cầu, mọi luồng chính (Check-in, Xem mục tiêu) đều chỉ cách người dùng đúng 1-2 lần chạm.

Bạn có thể báo lại cho mình nếu có điểm nào trong Wireflow này đi lệch với mong muốn của bạn, hoặc bạn muốn thêm/bớt tính năng nào nhé!
