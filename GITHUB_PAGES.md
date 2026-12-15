# Xuất bản phunnn bằng GitHub Pages

## 1. Đưa mã nguồn lên GitHub
1. Tạo repository mới tên `phunnn`.
2. Chọn Public nếu chấp nhận công khai mã nguồn.
3. Giải nén gói này trên máy.
4. Upload **toàn bộ nội dung bên trong thư mục `phunnn_current`** lên thư mục gốc của repository (không upload nguyên thư mục bọc `phunnn_current`).
5. Đảm bảo `index.html`, các file `*.dc.html` và thư mục `_runtime` nằm ở cùng cấp như trong gói.

## 2. Bật GitHub Pages
1. Mở repository → Settings → Pages.
2. Trong Build and deployment, chọn `Deploy from a branch`.
3. Branch chọn `main`, folder chọn `/ (root)` → Save.
4. Chờ GitHub hoàn tất triển khai, sau đó mở URL Pages hiển thị trong phần Pages.

## 3. Lưu ý kiểm thử
- `index.html` là bản sao của `Account.dc.html`, dùng làm trang đăng nhập mặc định.
- Các trang còn lại được mở bằng đường dẫn tương ứng, ví dụ `Home.dc.html`, `Setup.dc.html`, `Main.dc.html`.
- Đây là bản thử nghiệm tĩnh: dữ liệu hiện lưu trong trình duyệt (localStorage), không đồng bộ giữa thiết bị/trình duyệt và không có Google OAuth thật.
- Các trang Desktop và Mobile hiện là hai file riêng. Pages không tự chuyển giữa hai file theo kích thước màn hình; cần kiểm thử riêng các trang `*Mobile.dc.html` bằng cách mở URL tương ứng.
- GitHub Pages công khai nội dung của repository. Không đưa mật khẩu, khóa bí mật, service-role key hay dữ liệu cá nhân lên repository.
