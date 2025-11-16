Speaker Notes (để trình bày ~5 phút)

Slide 1 — Tiêu đề & Giới thiệu (20-25s)

- Xin chào, chúng tôi là nhóm ...
- Giới thiệu nhanh mục tiêu: Xây dựng ứng dụng đặt món mobile, UX tối ưu cho người dùng.

Slide 2 — Kiến trúc & Tổ chức dự án (40s)

- Frontend dùng React Native bằng Expo, cấu hình navigation bằng `@react-navigation/stack`.
- State chính (giỏ hàng, voucher) quản lý bằng Context API (`contexts/CartContext.js`, `VoucherContext.js`).
- Backend là Node + Express, chạy port 7777, dùng MySQL (kết nối `mysql2`).
- File structure: `screens/` chứa màn hình, `assets/` chứa ảnh.

Slide 3 — Thiết kế UI/UX (40s)

- Màn hình Home tập trung highlight banner, recommendations, quick categories.
- Màn hình Restaurant/ FoodDetails hiển thị ảnh, mô tả, tags, reviews.
- UX chú trọng giảm số thao tác để đặt món: select -> add -> checkout.
- Sử dụng components có sẵn, consistency về spacing/typography.

Slide 4 — Backend & Database (40s)

- Backend cung cấp các endpoint REST: `/restaurants`, `/banners`, `/cart`, `/register`, `/login`, `/create-order`.
- Authentication: bcrypt để hash password; session dùng `express-session`.
- Database: MySQL với bảng Users, MenuItems, CartItems, Orders, Addresses, Vouchers.

Slide 5 — Quy trình SDLC & Vai trò (35s)

- Đề xuất làm theo sprint 1 tuần: phân tích -> phát triển -> review -> testing.
- Vai trò: 1 PM (quản lý tiến độ), 2 Frontend (screens, navigation, contexts), 1 Backend (API, DB), 1 UI/UX, 1 QA.
- Tiến trình dự kiến cho buổi trình bày: demo + Q&A.

Slide 6 — Nội dung đặc biệt hiện thực (35s)

- Local persistence: `AsyncStorage` lưu token/giỏ hàng tạm.
- Performance: giảm re-render, tối ưu list bằng `FlatList`, tải ảnh dạng lazy.
- Database: index cho cột tìm kiếm, tránh truy vấn nặng ở endpoint trả danh sách.

Slide 7 — Demo ngắn & Kết luận (30s)

- Quay nhanh luồng: mở app -> tìm nhà hàng -> thêm món -> order review -> gọi API `create-order`.
- Kết luận: app đã thực hiện core features, đề xuất cải tiến: cache API, push notifications, deploy backend lên cloud.

Thời lượng dự kiến: 300s tổng; mỗi thành viên trình bày 1-2 slide theo phân công.

Gợi ý phân công (ví dụ cho nhóm 4-5 người):

- Frontend lead: Slide 2 + demo phần UI
- UI/UX: Slide 3
- Backend: Slide 4 + Slide 6 (kỹ thuật)
- PM/QA: Slide 5 + Slide 7 (kết luận, Q&A)

Chuẩn bị trước: mở project, chạy server (`Server\server.js`) và app Expo để demo live nếu có thể.
