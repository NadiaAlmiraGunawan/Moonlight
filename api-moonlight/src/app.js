const express = require("express");
const path = require("path");
const cors = require("cors"); // <-- 1. Tambahkan import CORS di sini

const authRoutes = require("./routes/auth.route");
const categoryRoutes = require("./routes/category.route");
const productRoutes = require("./routes/produk.route");
const tableRoutes = require("./routes/table.route");
const reservationRoutes = require("./routes/reservation.route");
const orderRoutes = require('./routes/orders.route');
const reportRoutes = require('./routes/report.route');

const app = express();

// 2. Gunakan CORS agar Web (Chrome) diizinkan mengakses Backend
app.use(cors()); 

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use("/uploads", express.static(path.join(__dirname, "../uploads")));

app.use("/api/auth", authRoutes);
app.use("/api/categories", categoryRoutes);
app.use("/api/products", productRoutes);
app.use("/api/tables", tableRoutes);
app.use("/api/reservations", reservationRoutes);
app.use('/api/orders', orderRoutes);
app.use('/api/reports', reportRoutes);

app.get("/", (req, res) => {
  res.json({ success: true, message: "Moonlight API is running" });
});

module.exports = app;