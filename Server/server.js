const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");
const bcrypt = require("bcrypt"); // Nếu dùng bcrypt
const session = require("express-session");
const path = require("path");
require("dotenv").config({ path: path.join(__dirname, ".env") });

const app = express();
const port = 7777;

// Thiết lập kết nối MySQL (ưu tiên biến môi trường)
const db = mysql.createConnection({
  host: process.env.MYSQL_HOST || "",
  user: process.env.MYSQL_USER || "root",
  password: process.env.MYSQL_PASSWORD ?? "",
  database: process.env.MYSQL_DATABASE || "food_ordering_system",
  port: Number(process.env.MYSQL_PORT || 3306),
});

db.connect((err) => {
  if (err) {
    if (err && err.code === "ER_ACCESS_DENIED_ERROR") {
      console.error("Kết nối thất bại: Sai thông tin đăng nhập MySQL.");
      console.error(
        "Vui lòng cấu hình biến môi trường MYSQL_USER và MYSQL_PASSWORD trong file .env."
      );
    } else {
      console.error("Kết nối thất bại: ", err);
    }
    return;
  }
  console.log("Đã kết nối tới MySQL");
});

// Middleware để parse JSON và sử dụng cors
app.use(express.json());
app.use(cors({ origin: "*" }));
app.use(
  session({
    secret: "your_secret_key",
    resave: false,
    saveUninitialized: true,
  })
);

// API để lấy danh sách người dùng
app.get("/users", (req, res) => {
  db.query("SELECT * FROM Users", (err, results) => {
    if (err) {
      return res.status(500).send(err);
    }
    res.json(results);
  });
});

app.get("/users/:id", (req, res) => {
  const { id } = req.params;
  const query = "SELECT name FROM Users WHERE id = ?";
  db.query(query, [id], (err, results) => {
    if (err) {
      return res.status(500).json({ error: "Error fetching user information" });
    }
    if (results.length === 0) {
      return res.status(404).json({ error: "User not found" });
    }
    res.status(200).json(results[0]);
  });
});

// API lấy danh mục
app.get("/categories", (req, res) => {
  db.query("SELECT * FROM categories", (err, results) => {
    if (err) {
      console.error("Error fetching categories:", err);
      return res.status(500).json({ error: "Error fetching categories" });
    }
    res.json(results);
  });
});

// API lấy thông tin khuyến mãi
app.get("/promotions", (req, res) => {
  db.query("SELECT * FROM promotions", (err, results) => {
    if (err) {
      console.error("Error fetching promotions:", err);
      return res.status(500).json({ error: "Error fetching promotions" });
    }
    res.json(results);
  });
});

// API lấy sản phẩm đề xuất
app.get("/recommended", (req, res) => {
  db.query("SELECT * FROM recommended_items", (err, results) => {
    if (err) {
      console.error("Error fetching recommended items:", err);
      return res
        .status(500)
        .json({ error: "Error fetching recommended items" });
    }
    res.json(results);
  });
});

// API lấy sản phẩm giảm giá
app.get("/sales", (req, res) => {
  db.query("SELECT * FROM sale_items", (err, results) => {
    if (err) {
      console.error("Error fetching sale items:", err);
      return res.status(500).json({ error: "Error fetching sale items" });
    }
    res.json(results);
  });
});

// API lấy danh sách nhà hàng
app.get("/restaurants", (req, res) => {
  db.query("SELECT * FROM restaurants", (err, results) => {
    if (err) {
      return res.status(500).send(err);
    }
    // Chuyển đổi tags từ chuỗi thành mảng
    const transformedResults = results.map((item) => ({
      ...item,
      tags: item.tags ? item.tags.split(",").map((tag) => tag.trim()) : [], // Nếu tags có giá trị, chuyển thành mảng
    }));
    res.json(transformedResults);
  });
});

// API lấy chi tiết nhà hàng
app.get("/restaurants/:id", (req, res) => {
  const restaurantId = req.params.id;
  db.query(
    "SELECT * FROM restaurants WHERE id = ?",
    [restaurantId],
    (err, results) => {
      if (err) {
        return res.status(500).send(err);
      }
      if (results.length === 0) {
        return res.status(404).send("Restaurant not found");
      }
      const restaurant = results[0];

      // Chuyển đổi dữ liệu phù hợp với giao diện
      const transformedRestaurant = {
        id: restaurant.id,
        name: restaurant.name,
        type: restaurant.type,
        time: restaurant.time,
        rating: restaurant.rating,
        tags: restaurant.tags
          ? restaurant.tags.split(",").map((tag) => tag.trim())
          : [],
        image_path: restaurant.image_path,
        address: restaurant.address,
        open_time: restaurant.open_time,
        close_time: restaurant.close_time,
        reviews_count: restaurant.reviews,
        min_price: restaurant.min_price,
        max_price: restaurant.max_price,
        price_range: `$${restaurant.min_price} - $${restaurant.max_price}`,
        distance: `${restaurant.distance} km`,
        voucher_count: restaurant.voucher_count, // Thêm voucher_count
        review_count: restaurant.review_count, // Thêm review_count
      };

      res.json(transformedRestaurant);
    }
  );
});

// API lấy tất cả các món ăn của nhà hàng
app.get("/restaurants/:id/menu", (req, res) => {
  const restaurantId = req.params.id;
  db.query(
    'SELECT * FROM MenuItems WHERE restaurant_id = ? AND item_type = "Menu"',
    [restaurantId],
    (err, results) => {
      if (err) {
        return res.status(500).send(err);
      }
      res.json(results);
    }
  );
});

// API lấy tất cả combo của nhà hàng
app.get("/restaurants/:id/combos", (req, res) => {
  const restaurantId = req.params.id;
  db.query(
    'SELECT * FROM MenuItems WHERE restaurant_id = ? AND item_type = "Combo"',
    [restaurantId],
    (err, results) => {
      if (err) {
        return res.status(500).send(err);
      }
      res.json(results);
    }
  );
});

// API lấy tất cả sản phẩm "Recommended For You"
app.get("/restaurants/:id/recommendedforyo", (req, res) => {
  const restaurantId = req.params.id;
  db.query(
    'SELECT * FROM MenuItems WHERE restaurant_id = ? AND item_type = "Recommend"',
    [restaurantId],
    (err, results) => {
      if (err) {
        return res.status(500).send(err);
      }
      // Chuyển đổi tags từ chuỗi thành mảng nếu cần
      const transformedResults = results.map((item) => ({
        ...item,
        tags: item.tags ? item.tags.split(",").map((tag) => tag.trim()) : [], // Nếu tags có giá trị, chuyển thành mảng
      }));
      res.json(transformedResults);
    }
  );
});

// API lấy sản phẩm được đề xuất cho bạn (Recommended For You)
app.get("/recommendedforyou", (req, res) => {
  db.query("SELECT * FROM recommended_for_you", (err, results) => {
    if (err) {
      return res.status(500).send(err);
    }
    // Chuyển đổi tags từ chuỗi thành mảng
    const transformedResults = results.map((item) => ({
      ...item,
      tags: item.tags ? item.tags.split(",").map((tag) => tag.trim()) : [], // Nếu tags có giá trị, chuyển thành mảng
    }));
    res.json(transformedResults);
  });
});
// API lấy đánh giá của nhà hàng
app.get("/restaurants/:id/reviews", (req, res) => {
  const restaurantId = req.params.id;
  db.query(
    "SELECT * FROM Reviews WHERE restaurant_id = ?",
    [restaurantId],
    (err, results) => {
      if (err) {
        return res.status(500).send(err);
      }
      res.json(results);
    }
  );
});
// API lấy danh sách banners
app.get("/banners", (req, res) => {
  db.query("SELECT * FROM banners", (err, results) => {
    if (err) {
      console.error("Error fetching banners:", err);
      return res.status(500).json({ error: "Error fetching banners" });
    }
    res.json(results);
  });
});

// API thêm món vào giỏ hàng
// API để thêm món vào giỏ hàng
app.post("/cart", (req, res) => {
  const {
    userId,
    menuItemId,
    size,
    toppings,
    spiciness,
    specialNote,
    quantity,
    totalPrice,
  } = req.body;

  // Check if userId is valid
  if (!userId) {
    return res.status(400).send("User ID is required");
  }

  const toppingsString =
    toppings && Array.isArray(toppings) ? toppings.join(",") : null;

  // Fetch name and image from the MenuItems table
  db.query(
    "SELECT name, image FROM MenuItems WHERE id = ?",
    [menuItemId],
    (err, menuResults) => {
      if (err) {
        console.error("Error querying MenuItems:", err);
        return res.status(500).send("Internal Server Error");
      }

      if (menuResults.length === 0) {
        return res.status(404).send("Menu item not found");
      }

      const { name, image } = menuResults[0];

      // Check if the item already exists in the user's cart
      db.query(
        `SELECT * FROM CartItems 
       WHERE user_id = ? AND menu_item_id = ? AND size = ? AND toppings = ? AND spiciness = ? AND special_note = ?`,
        [userId, menuItemId, size, toppingsString, spiciness, specialNote],
        (err, results) => {
          if (err) {
            console.error("Error querying CartItems:", err);
            return res.status(500).send("Internal Server Error");
          }

          if (results.length > 0) {
            // If the item exists, update the quantity and total price
            const existingItem = results[0];
            const newQuantity = existingItem.quantity + quantity;

            db.query(
              `UPDATE CartItems 
             SET quantity = ?, total_price = ? 
             WHERE id = ?`,
              [newQuantity, totalPrice * newQuantity, existingItem.id],
              (updateErr) => {
                if (updateErr) {
                  console.error("Error updating CartItems:", updateErr);
                  return res.status(500).send("Internal Server Error");
                }
                res.status(200).send("Item quantity updated in cart");
              }
            );
          } else {
            // If the item doesn't exist, insert it into the cart
            db.query(
              `INSERT INTO CartItems 
             (user_id, menu_item_id, size, toppings, spiciness, quantity, special_note, total_price, name, image) 
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
              [
                userId,
                menuItemId,
                size,
                toppingsString,
                spiciness,
                quantity,
                specialNote,
                totalPrice,
                name,
                image,
              ],
              (insertErr) => {
                if (insertErr) {
                  console.error("Error inserting into CartItems:", insertErr);
                  return res.status(500).send("Internal Server Error");
                }
                res.status(200).send("Item added to cart");
              }
            );
          }
        }
      );
    }
  );
});

// API để cập nhật số lượng hoặc chi tiết món trong giỏ hàng
// Backend - app.js
app.put("/cart/:id", (req, res) => {
  const { id } = req.params;
  const { quantity, total_price } = req.body;

  const query =
    "UPDATE CartItems SET quantity = ?, total_price = ? WHERE id = ?";
  db.query(query, [quantity, total_price, id], (err, result) => {
    if (err) {
      console.error("Error updating cart item:", err);
      return res.status(500).json({ error: "Database update failed" });
    }
    res.status(200).json({ message: "Cart item updated successfully" });
  });
});

// API để xóa món ăn khỏi giỏ hàng
// API để xóa món ăn khỏi giỏ hàng
app.delete("/cart/:id", (req, res) => {
  const cartItemId = req.params.id;

  db.query("DELETE FROM CartItems WHERE id = ?", [cartItemId], (err) => {
    if (err) {
      return res.status(500).send(err);
    }
    res.status(200).send("Cart item removed");
  });
});

app.get("/addresses/:id", (req, res) => {
  const userId = req.params.id;

  if (!userId) {
    return res.status(400).json({ error: "Thiếu user_id." });
  }

  const query = `SELECT * FROM Addresses WHERE user_id = ?`;

  db.query(query, [userId], (err, results) => {
    if (err) {
      console.error("Lỗi khi lấy danh sách địa chỉ:", err);
      res
        .status(500)
        .json({ error: "Đã có lỗi xảy ra khi lấy danh sách địa chỉ." });
    } else {
      if (results.length > 0) {
        res.status(200).json(results);
      } else {
        res
          .status(404)
          .json({ message: "Không tìm thấy địa chỉ nào cho user_id này." });
      }
    }
  });
});

// API endpoint để thêm địa chỉ mới
app.post("/addresses", (req, res) => {
  const {
    user_id,
    label,
    address,
    city,
    postal_code,
    phone_number,
    name,
    note,
  } = req.body;

  if (!user_id || !address || !phone_number || !name || !city) {
    return res
      .status(400)
      .json({ error: "Các trường bắt buộc không được bỏ trống." });
  }

  const query = `
    INSERT INTO Addresses (user_id, label, address, city, postal_code, phone_number, name, note, created_at, updated_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
  `;

  db.query(
    query,
    [user_id, label, address, city, postal_code, phone_number, name, note],
    (err, result) => {
      if (err) {
        console.error("Lỗi khi thêm địa chỉ:", err);
        res.status(500).json({ error: "Đã có lỗi xảy ra khi thêm địa chỉ." });
      } else {
        res.status(201).json({
          message: "Thêm địa chỉ thành công!",
          addressId: result.insertId,
        });
      }
    }
  );
});
app.get("/payment-methods", (req, res) => {
  const query = "SELECT * FROM PaymentMethods";
  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching payment methods:", err);
      res.status(500).json({ error: "Error fetching payment methods" });
    } else {
      res.status(200).json(results);
    }
  });
});

app.get("/vouchers", (req, res) => {
  const query = `SELECT * FROM Vouchers`;

  db.query(query, (err, results) => {
    if (err) {
      console.error("Lỗi khi lấy danh sách voucher:", err);
      res
        .status(500)
        .json({ error: "Đã có lỗi xảy ra khi lấy danh sách voucher." });
    } else {
      res.status(200).json(results);
    }
  });
});

// Register endpoint
app.post("/register", (req, res) => {
  const { name, email, phone_number, password } = req.body;

  if (!name || !email || !password) {
    return res.status(400).json({ error: "Please fill all required fields" });
  }

  // Hash the password before saving it to the database
  bcrypt.hash(password, 10, (err, hashedPassword) => {
    if (err) {
      return res.status(500).json({ error: "Failed to hash password" });
    }

    const query =
      "INSERT INTO Users (name, email, phone_number, password) VALUES (?, ?, ?, ?)";
    db.query(
      query,
      [name, email, phone_number || null, hashedPassword],
      (err, result) => {
        if (err) {
          console.error("Error inserting user:", err);
          // Kiểm tra lỗi duplicate email
          if (err.code === "ER_DUP_ENTRY") {
            return res.status(409).json({
              error: "Email already exists. Please use a different email.",
            });
          }
          return res
            .status(500)
            .json({ error: "Something went wrong, please try again" });
        }
        res.status(201).json({ message: "Account created successfully" });
      }
    );
  });
});

// Login endpoint
app.post("/login", async (req, res) => {
  const { email, password } = req.body;

  try {
    const [userResult] = await db
      .promise()
      .query("SELECT * FROM Users WHERE email = ?", [email]);

    if (userResult.length === 0) {
      return res.status(401).json({ error: "Invalid email or password" });
    }

    const user = userResult[0];
    const isMatch = await bcrypt.compare(password, user.password);

    if (!isMatch) {
      return res.status(401).json({ error: "Invalid email or password" });
    }

    res.status(200).json({
      message: "Login successful",
      user_id: user.id, // Trả về user_id để lưu ở frontend
    });
  } catch (error) {
    console.error("Error logging in:", error);
    res.status(500).json({ error: "Something went wrong" });
  }
});

app.post("/create-order", (req, res) => {
  const {
    user_id,
    address_id,
    delivery_address,
    delivery_name,
    delivery_phone,
    delivery_time,
    payment_method_id,
    voucher_id,
    promotion,
    delivery_fee,
    total_price,
  } = req.body;

  if (!user_id || !delivery_address || !delivery_name || !delivery_phone) {
    return res.status(400).json({ error: "Missing required fields" });
  }

  const query = `
    INSERT INTO Orders 
    (user_id, address_id, delivery_address, delivery_name, delivery_phone, delivery_time, payment_method_id, voucher_id, promotion, delivery_fee, total_price)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  `;

  db.query(
    query,
    [
      user_id,
      address_id,
      delivery_address,
      delivery_name,
      delivery_phone,
      delivery_time,
      payment_method_id,
      voucher_id,
      promotion,
      delivery_fee,
      total_price,
    ],
    (err, result) => {
      if (err) {
        console.error("Error inserting order:", err);
        return res.status(500).json({ error: "Failed to create order" });
      }
      res.status(201).json({
        message: "Order created successfully",
        order_id: result.insertId,
      });
    }
  );
});

// Get current user endpoint
app.get("/user-info", (req, res) => {
  if (!req.session.userId) {
    return res.status(401).json({ error: "Unauthorized" });
  }

  res.status(200).json({ username: req.session.username });
});

// Lắng nghe trên cổng 7777
app.listen(port, () => {
  console.log(`Server đang chạy tại http://localhost:${port}`);
});
