Slide 1 — Tiêu đề & Giới thiệu

- **Tiêu đề dự án:** Ứng dụng đặt món (Food Ordering App)
- **Nhóm / Thành viên:** (Điền tên nhóm và thành viên tương ứng)
- **Thời lượng trình bày:** 5 phút

Slide 2 — Kiến trúc & Tổ chức dự án

- **Frontend:** React Native (Expo) — Navigation Stack, Context API
- **Backend:** Node.js + Express
- **Database:** MySQL (kết nối qua `mysql2`)
- **Tổ chức code:** thư mục `screens/`, `contexts/`, `assets/`

Slide 3 — Thiết kế UI/UX

- **Nguyên tắc:** mobile-first, tối giản, trực quan cho đặt món nhanh
- **Các màn hình chính:** Home, Category, Restaurant, FoodDetails, Cart, Checkout, Account
- **Thành phần UI đặc biệt:** bản đồ (`react-native-maps`), image picker, date/time picker

Slide 4 — Backend & Database

- **API chính:** `/restaurants`, `/menu`, `/cart`, `/register`, `/login`, `/create-order`
- **Authentication:** Hash password với `bcrypt`, session với `express-session`
- **DB schema (tóm tắt):** Users, Restaurants, MenuItems, CartItems, Orders, Addresses, Vouchers

Slide 5 — Quy trình SDLC & Vai trò

- **Quy trình:** Scrum/Iterative (gợi ý sprint 1-2 tuần)
- **Vai trò đề xuất:** PM, Frontend dev, Backend dev, UI/UX, Tester
- **Công cụ:** Git (branching), Trello/Jira, Postman

Slide 6 — Nội dung đặc biệt hiện thực trong project

- **Local state & persistence:** `@react-native-async-storage/async-storage` + Context cho giỏ hàng
- **Performance:** lazy load images, caching responses (có thể thêm `axios` interceptors)
- **Scaling backend:** pagination, index DB, connection pooling

Slide 7 — Demo ngắn & Kết luận

- **Các bước demo:** mở app -> chọn nhà hàng -> thêm món -> review order -> thanh toán
- **Kết luận:** Tóm tắt điểm mạnh, điểm cần cải thiện, hướng phát triển tiếp theo

Ghi chú: mỗi slide ~40-60 giây để trình bày trong 5 phút (7 slide x ~40s = ~4m40s).
