const prisma = require('../lib/prisma');
const fs = require('fs');
const path = require('path');

// 1. Upload ảnh
exports.uploadPhoto = (req, res) => {
  if (!req.file) {
    return res.status(400).json({ success: false, message: 'No file uploaded' });
  }

  // Trả về URL để Client có thể hiển thị/lưu vào Journey
  const fileUrl = `/uploads/${req.file.filename}`;
  res.json({ 
    success: true, 
    message: 'Photo uploaded successfully', 
    url: fileUrl,
    filename: req.file.filename 
  });
};

// 2. Lấy tất cả ảnh của tôi (Từ các Journey)
exports.getMyPhotos = async (req, res) => {
  try {
    const journeys = await prisma.journey.findMany({
      where: { userId: req.user.id },
      select: { images: true }
    });

    // Gom tất cả mảng images lại thành 1 mảng duy nhất
    const allPhotos = journeys.flatMap(j => j.images);
    
    res.json({ success: true, data: allPhotos });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error fetching photos', error: error.message });
  }
};

// 3. Xóa ảnh vật lý
exports.deletePhoto = async (req, res) => {
  const { filename } = req.params;
  const filePath = path.join(__dirname, '../../uploads', filename);

  try {
    if (fs.existsSync(filePath)) {
      fs.unlinkSync(filePath);
      res.json({ success: true, message: 'Photo deleted from server' });
    } else {
      res.status(404).json({ success: false, message: 'File not found' });
    }
  } catch (error) {
    res.status(500).json({ success: false, message: 'Delete failed', error: error.message });
  }
};
