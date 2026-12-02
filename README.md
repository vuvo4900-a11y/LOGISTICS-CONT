# Logistics Team Manager

Website quản lý logistics dạng tĩnh, phù hợp triển khai bằng GitHub Pages.

## Chức năng
- Container và cutoff
- Tài xế, khai báo tuyến chuyên chạy
- Kho hàng và tồn kho
- Lịch sử điều xe (Shanghai, Kobe, Busan, NHT...)
- Lịch sử hạ container
- Cảnh báo cutoff và tồn kho thấp
- Báo cáo lượt điều xe theo tuyến, lượt hạ cont theo tháng
- Xuất/nhập file sao lưu JSON

## Chạy thử
Mở `index.html` bằng trình duyệt.

## Đưa lên GitHub Pages
1. Tạo repository mới trên GitHub, ví dụ `logistics-team`.
2. Chọn Public (hoặc cấu hình Pages phù hợp với gói/tổ chức của bạn).
3. Upload `index.html` lên thư mục gốc của repository và commit.
4. Vào Settings → Pages.
5. Ở Build and deployment chọn `Deploy from a branch`.
6. Chọn Branch `main`, Folder `/ (root)`, nhấn Save.
7. Chờ GitHub Pages triển khai, URL thường có dạng `https://TEN-GITHUB.github.io/logistics-team/`.

## Lưu ý quan trọng về dữ liệu team
Bản hiện tại lưu dữ liệu trong `localStorage` của trình duyệt. GitHub Pages chỉ host website tĩnh, không tự tạo cơ sở dữ liệu chung. Vì vậy:
- Dữ liệu nhập trên máy A không tự xuất hiện trên máy B.
- Mỗi người nên xuất JSON sao lưu thường xuyên.
- Không nhập dữ liệu nhạy cảm hoặc thông tin cá nhân không cần thiết.
- Muốn nhiều nhân viên cùng xem/sửa một bộ dữ liệu đồng bộ, cần kết nối backend có đăng nhập và database (ví dụ Supabase hoặc Firebase). Không nên dùng file JSON trong repository làm database vì dễ lộ dữ liệu và xung đột khi nhiều người cập nhật.
