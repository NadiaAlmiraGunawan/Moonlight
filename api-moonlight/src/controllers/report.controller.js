const db = require('../config/db');

exports.getSummary = async (req, res) => {
  try {
    // 1. Hitung Total Pendapatan (hanya dari pesanan yang tidak batal/pending)
    const [revenueResult] = await db.query(`
      SELECT SUM(total_price) AS total_revenue 
      FROM orders 
      WHERE status IN ('processing', 'completed')
    `);
    
    // 2. Hitung Total Pesanan (seluruh pesanan)
    const [ordersResult] = await db.query('SELECT COUNT(*) AS total_orders FROM orders');

    // 3. Hitung Total Reservasi (seluruh reservasi)
    const [reservationsResult] = await db.query('SELECT COUNT(*) AS total_reservations FROM reservations');

    // Jika belum ada pesanan, SUM akan mengembalikan null. Kita ubah jadi 0.
    const totalRevenue = revenueResult[0].total_revenue || 0;
    const totalOrders = ordersResult[0].total_orders || 0;
    const totalReservations = reservationsResult[0].total_reservations || 0;

    res.status(200).json({
      success: true,
      data: {
        totalRevenue: parseFloat(totalRevenue),
        totalOrders,
        totalReservations
      }
    });
  } catch (error) {
    console.error('Error getSummary:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan pada server' });
  }
};