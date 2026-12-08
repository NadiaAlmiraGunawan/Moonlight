const express = require('express');
const router = express.Router();
const reportController = require('../controllers/report.controller');
const { verifyToken } = require('../middlewares/auth.middleware');
const { isAdmin } = require('../middlewares/role.middleware');

// Hanya admin yang bisa melihat laporan
router.get('/summary', verifyToken, isAdmin, reportController.getSummary);

module.exports = router;