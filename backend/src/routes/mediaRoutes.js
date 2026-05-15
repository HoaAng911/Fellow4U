const express = require('express');
const router = express.Router();
const mediaController = require('../controllers/mediaController');
const authMiddleware = require('../middlewares/authMiddleware');
const multer = require('multer');
const path = require('path');

// Cấu hình lưu trữ Local
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, 'uploads/');
  },
  filename: (req, file, cb) => {
    cb(null, Date.now() + path.extname(file.originalname));
  }
});
const upload = multer({ storage: storage });

router.use(authMiddleware);

router.post('/upload', upload.single('photo'), mediaController.uploadPhoto);
router.get('/photos', mediaController.getMyPhotos);
router.delete('/:filename', mediaController.deletePhoto);

module.exports = router;
