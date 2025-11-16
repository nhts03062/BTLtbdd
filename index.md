# Hướng dẫn cài đặt dự án

## Yêu cầu hệ thống

- Node.js (phiên bản mới nhất)
- npm (đi kèm với Node.js)
- Một trình soạn thảo mã nguồn (khuyến nghị Visual Studio Code)

## Các bước cài đặt

### 1. Cài đặt Node.js và npm

- Tải và cài đặt Node.js từ [trang chủ Node.js](https://nodejs.org/).
- Kiểm tra cài đặt bằng cách chạy lệnh sau trong terminal:
  ```bash
  node -v
  npm -v
  ```

### 2. Cài đặt các gói phụ thuộc

- Mở terminal và điều hướng đến thư mục gốc của dự án:
  ```bash
  cd t:\datingApp\foods
  ```
- Cài đặt các gói phụ thuộc bằng lệnh:
  ```bash
  npm install
  ```

### 3. Chạy ứng dụng React Native

- Đảm bảo rằng bạn đã cài đặt Expo CLI:
  ```bash
  npm install -g expo-cli
  ```
- Chạy ứng dụng:
  ```bash
  expo start
  ```
- Mở ứng dụng Expo Go trên điện thoại và quét mã QR để xem ứng dụng.

### 4. Cài đặt và chạy server

- Điều hướng đến thư mục `Server`:
  ```bash
  cd t:\datingApp\Server
  ```
- Cài đặt các gói phụ thuộc:
  ```bash
  npm install
  ```
- Chạy server:
  ```bash
  node server.js
  ```

### 5. Kiểm tra lỗi

- Nếu gặp lỗi, kiểm tra lại các bước cài đặt và đảm bảo rằng tất cả các gói phụ thuộc đã được cài đặt đúng cách.
- Kiểm tra log trong terminal để xác định nguyên nhân lỗi.

## Ghi chú

- Đảm bảo rằng bạn có kết nối internet ổn định trong quá trình cài đặt.
- Nếu cần hỗ trợ, hãy liên hệ với nhóm phát triển
- Sử dụng xampp(mysql)
