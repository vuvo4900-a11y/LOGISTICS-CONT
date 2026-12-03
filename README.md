# Logistics Desk — triển khai GitHub Pages + Supabase

## Kiến trúc
- GitHub Pages: host giao diện website.
- Supabase Auth: đăng nhập bằng một tài khoản email/mật khẩu dùng chung.
- Supabase Database: một bộ dữ liệu dùng chung cho cả team.
- Supabase Realtime: cập nhật thay đổi giữa các máy đang mở website.

## 1. Tạo database Supabase
1. Tạo project tại https://supabase.com/.
2. Vào SQL Editor → New query.
3. Mở `supabase.sql`, sao chép toàn bộ nội dung, dán vào SQL Editor và Run.
4. Vào Project Settings → API (hoặc Data API / API Keys tùy giao diện).
5. Sao chép Project URL và anon/public key. KHÔNG dùng `service_role` key trong website.

## 2. Tạo tài khoản chung
1. Vào Authentication → Users → Add user.
2. Tạo một email và mật khẩu dành riêng cho team.
3. Gửi thông tin đăng nhập qua kênh nội bộ an toàn cho 2–4 thành viên.
4. Không bật đăng ký công khai (public signups) nếu chỉ muốn dùng tài khoản được tạo thủ công.
5. Vì đây là tài khoản dùng chung, mọi thao tác sẽ được ghi nhận dưới cùng một user; không thể xác định chính xác ai đã sửa bản ghi.

## 3. Kết nối website
Mở `index.html`, tìm hai dòng:
```js
const SUPABASE_URL="YOUR_SUPABASE_PROJECT_URL";
const SUPABASE_ANON_KEY="YOUR_SUPABASE_ANON_KEY";
```
Thay bằng Project URL và anon/public key lấy ở bước 1. Ví dụ:
```js
const SUPABASE_URL="https://abcdefgh.supabase.co";
const SUPABASE_ANON_KEY="eyJ...";
```
Anon/public key được thiết kế để dùng ở trình duyệt; bảo mật dữ liệu dựa trên Row Level Security. Tuyệt đối không đưa service_role key lên GitHub.

## 4. Đưa lên GitHub Pages
1. Tạo repository trên GitHub, ví dụ `logistics-desk`.
2. Upload `index.html` lên thư mục gốc. Có thể upload thêm `supabase.sql` và README.
3. Vào Settings → Pages.
4. Build and deployment → Deploy from a branch.
5. Branch `main`, folder `/(root)` → Save.
6. Chờ triển khai và mở URL GitHub Pages hiển thị ở mục Pages.

## 5. Cách team sử dụng
- Cả team mở cùng URL website.
- Mỗi người đăng nhập bằng email/mật khẩu chung.
- Dữ liệu container (kèm SI/VGM/CY cut-off), tài xế, điều xe và lịch sử hạ cont được lưu ở Supabase.
- Khi trạng thái container được chuyển từ trạng thái khác sang “Đã hạ cont”, website tự tạo một dòng trong Lịch sử hạ container. Nếu sửa các thông tin khác khi container vẫn ở trạng thái “Đã hạ cont”, website không tạo thêm dòng lịch sử trùng.
- Khi một máy thêm/sửa/xóa dữ liệu, các máy đang mở website sẽ nhận cập nhật realtime.

## Lưu ý
- Dùng chung tài khoản nghĩa là không có nhật ký theo từng nhân viên. Nếu cần biết ai sửa gì, hãy chuyển sang tài khoản riêng từng người.
- Nên bật xác thực hai yếu tố cho email quản trị, đặt mật khẩu mạnh và chỉ chia sẻ trong team.
- Không lưu mật khẩu, thông tin nhạy cảm hoặc dữ liệu khách hàng không cần thiết.
- Website cần internet và Supabase project đang hoạt động.
- Trước khi đưa dữ liệu thật vào, nên thử tạo/sửa/xóa một vài bản ghi mẫu.
