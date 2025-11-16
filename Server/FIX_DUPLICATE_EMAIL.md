# ✅ Đã sửa lỗi Duplicate Email khi đăng ký

## 🔧 Thay đổi trong Backend (server.js):

### Trước:
```javascript
if (err) {
  console.error('Error inserting user:', err);
  return res.status(500).json({ error: 'Something went wrong, please try again' });
}
```

### Sau:
```javascript
if (err) {
  console.error('Error inserting user:', err);
  // Kiểm tra lỗi duplicate email
  if (err.code === 'ER_DUP_ENTRY') {
    return res.status(409).json({ error: 'Email already exists. Please use a different email.' });
  }
  return res.status(500).json({ error: 'Something went wrong, please try again' });
}
```

## 🎯 Kết quả:

### Trước khi sửa:
- ❌ Server log lỗi nhưng không trả về message rõ ràng
- ❌ App hiển thị: "Something went wrong, please try again"
- ❌ Người dùng không biết email đã tồn tại

### Sau khi sửa:
- ✅ Server trả về status code 409 (Conflict)
- ✅ App hiển thị: "Email already exists. Please use a different email."
- ✅ Người dùng biết rõ lý do và cách khắc phục

## 🚀 Cách áp dụng:

**Restart Backend Server:**

1. Trong terminal đang chạy backend, nhấn **Ctrl+C**
2. Chạy lại: 
```cmd
cd D:\datingApp\Server
node server.js
```

Hoặc nếu dùng nodemon:
```cmd
npm start
```

## 📱 Test lại:

1. Mở app trên Expo
2. Thử đăng ký với email đã tồn tại (ví dụ: `huy@gmail.com`)
3. Sẽ thấy thông báo: **"Email already exists. Please use a different email."**

---
*Lỗi này là bình thường khi user cố gắng đăng ký với email đã tồn tại. Giờ app sẽ hiển thị thông báo rõ ràng hơn!*
