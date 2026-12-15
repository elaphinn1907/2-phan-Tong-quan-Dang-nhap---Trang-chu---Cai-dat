# phunnn — chạy thử Tổng quan, Đăng nhập, Trang chủ và Cài đặt

## 1. Chuẩn bị

- Giải nén toàn bộ ZIP vào một thư mục, ví dụ `C:\\phunnn`.
- Cần có Python 3 trên Windows. Không cần `npm install`, không cần Supabase và không cần tạo tài khoản thật ở giai đoạn mock này.
- Giữ nguyên thư mục `_runtime` cạnh các file `.dc.html`.

## 2. Mở ứng dụng

1. Mở thư mục vừa giải nén.
2. Nhấp đúp `CHAY_PHUNNN.bat`.
3. Trình duyệt mở trang Đăng nhập tại `http://localhost:8765/Account.dc.html`.
4. Để dừng máy chủ, quay lại cửa sổ đen và nhấn `Ctrl + C`.

Nếu Windows không nhận lệnh `py`, cài Python 3 hoặc chạy thủ công trong thư mục dự án:

```bat
python -m http.server 8765
```

Sau đó tự mở `http://localhost:8765/Account.dc.html`.

## 3. Kiểm thử ở hai kích thước

### Desktop 1280px

- Mở DevTools bằng `F12`.
- Tắt Device Toolbar (`Ctrl + Shift + M`) và đặt cửa sổ trình duyệt rộng ít nhất 1280px.
- Đặt zoom trình duyệt 100%.

### Mobile 390px

- Nhấn `Ctrl + Shift + M` để bật Device Toolbar.
- Chọn Responsive, nhập Width `390`, Height `844`, Scale `100%`.
- Kiểm tra từng trang theo các đường dẫn bên dưới; không cần điện thoại thật để giả lập kích thước.

## 4. Luồng kiểm thử chức năng

### A. Người dùng mới

1. Mở `Account.dc.html`.
2. Nhấn **Tiếp tục với Google**. Đây là mock; không có OAuth và không gửi thông tin tới Google.
3. Nhập một địa chỉ có dạng `tenbatky@gmail.com` (dữ liệu chỉ lưu cục bộ trong trình duyệt) rồi nhấn **Tiếp tục**.
4. Nhập nickname dài 3–20 ký tự, chỉ gồm chữ thường `a-z`, số `0-9`, dấu `_`.
5. Thử nickname sai định dạng như `ab` hoặc `miu!` để kiểm tra thông báo lỗi; sau đó tạo nickname hợp lệ.
6. Hoàn tất thiết lập ban đầu. Trang chủ phải hiện nút **Thiết lập ban đầu** trước khi hoàn tất; sau khi hoàn tất nút này không còn hiện.

### B. Người dùng đã có tài khoản

1. Từ biểu tượng hồ sơ ở Trang chủ, chọn **Đăng xuất**.
2. Đăng nhập lại bằng đúng Gmail vừa dùng ở bước A.
3. Tài khoản hiện hữu phải đi thẳng về Trang chủ, không yêu cầu tạo nickname và không hiện nút thiết lập ban đầu.

### C. Trang chủ và điều hướng

- Kiểm tra đủ bốn thẻ: **TKB**, **Deadline**, **Từ Vựng**, **NSTT**.
- Mở menu hồ sơ, kiểm tra tên/Gmail và nút đăng xuất.
- Mở biểu tượng bánh răng để vào Cài đặt.

### D. Cài đặt

- **Môn học:** sửa tên, đổi màu, đánh dấu yêu thích, thêm và xóa danh mục.
- **Tuần bắt đầu:** chọn Thứ 2 rồi Chủ nhật; giá trị được lưu chung trong `localStorage` bằng khóa `weekStart` để TKB dùng chung.
- **Nikki/NSTT:** kiểm tra hai máy chủ Việt Nam và Trung Quốc; mỗi máy chủ mặc định có hai tài khoản, có thể thêm/đổi tên/xóa nhưng không xóa xuống dưới hai tài khoản.
- **Tài khoản:** đổi nickname hợp lệ/không hợp lệ; đổi Gmail; chọn avatar ngẫu nhiên; tải ảnh PNG/JPG/WEBP/GIF tối đa 1,5 MB.
- **Giao diện:** thử Sáng, Tối, Tự động. Tự động chuyển tối trong khung 19:00–23:59 theo giờ thiết bị khi tải lại trang.

## 5. Danh sách trang để kiểm tra bố cục

| Trang | Desktop | Mobile |
|---|---|---|
| Tổng quan/TKB | `Main.dc.html` | `MainMobile.dc.html` |
| Đăng nhập | `Account.dc.html` | `AccountMobile.dc.html` |
| Trang chủ | `Home.dc.html` | `HomeMobile.dc.html` |
| Cài đặt/Thiết lập | `Setup.dc.html` | `SetupMobile.dc.html` |
| Deadline | `Deadline.dc.html` | `DeadlineMobile.dc.html` |
| Từ Vựng | `Vocab.dc.html` | `VocabMobile.dc.html` |
| NSTT | `Nikki.dc.html` | `NikkiMobile.dc.html` |

Ở mỗi kích thước, kiểm tra: không có thanh cuộn ngang ngoài ý muốn; nội dung không đè lên nhau; nút và chữ không bị cắt; menu không tràn khỏi mép; chữ đủ tương phản; khoảng cách giữa các khối nhất quán.

## 6. Dữ liệu thử và đặt lại

Dữ liệu mẫu nằm trong `localStorage` của trình duyệt, khóa `tt-store`. Muốn thử lại từ trạng thái người dùng mới: mở DevTools → Application → Local Storage → `http://localhost:8765` → xóa khóa `tt-store`, rồi tải lại trang. Chỉ xóa dữ liệu thử của ứng dụng này, không cần xóa dữ liệu trình duyệt khác.

## 7. Giới hạn hiện tại cần biết

- Đăng nhập Google hiện là mock nhập Gmail; chưa có OAuth thật.
- Dữ liệu đang lưu trên trình duyệt hiện tại, chưa đồng bộ giữa thiết bị và chưa kết nối Supabase.
- Phần kiểm tra trực quan tự động trong môi trường biên tập bị trình duyệt sandbox chặn (`ERR_BLOCKED_BY_ADMINISTRATOR`), nên chưa thể xác nhận thay Miu rằng toàn bộ 14 trang đã đạt ở 1280px và 390px. Đã kiểm tra tĩnh đủ 14 file và kiểm tra cú pháp JavaScript nhúng thành công. Cần chạy theo hướng dẫn trên máy của Miu để hoàn tất vòng kiểm tra trực quan trước khi chốt phần này.
