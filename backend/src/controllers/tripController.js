const prisma = require('../lib/prisma');

// 1. Lấy danh sách chuyến đi (Hỗ trợ lọc theo status)
exports.getAllTrips = async (req, res) => {
  const { status, search } = req.query;
  
  try {
    const trips = await prisma.trip.findMany({
      where: {
        AND: [
          status ? { status: { equals: status, mode: 'insensitive' } } : {},
          search ? {
            OR: [
              { title: { contains: search, mode: 'insensitive' } },
              { location: { contains: search, mode: 'insensitive' } }
            ]
          } : {}
        ]
      }
    });
    res.json({ success: true, data: trips });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error fetching trips', error: error.message });
  }
};

// 2. Chi tiết chuyến đi
exports.getTripById = async (req, res) => {
  try {
    const trip = await prisma.trip.findUnique({
      where: { id: parseInt(req.params.id) }
    });
    if (trip) {
      res.json({ success: true, data: trip });
    } else {
      res.status(404).json({ success: false, message: 'Trip not found' });
    }
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error fetching trip', error: error.message });
  }
};

// 3. Like/Unlike chuyến đi (Toggle)
exports.toggleLikeTrip = async (req, res) => {
  const { id } = req.params;
  try {
    const trip = await prisma.trip.findUnique({ where: { id: parseInt(id) } });
    if (!trip) return res.status(404).json({ success: false, message: 'Trip not found' });

    // Trong thực tế, cần bản Favorites để biết User đã like chưa.
    // Tạm thời Mentor chỉ demo logic tăng likesCount.
    const updatedTrip = await prisma.trip.update({
      where: { id: parseInt(id) },
      data: { likesCount: (trip.likesCount || 0) + 1 }
    });

    res.json({ success: true, message: 'Trip liked', data: updatedTrip });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Action failed', error: error.message });
  }
};

// 4. Tạo chuyến đi mới
exports.createTrip = async (req, res) => {
  try {
    const trip = await prisma.trip.create({
      data: req.body
    });
    res.json({ success: true, message: 'Trip created successfully', data: trip });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Creation failed', error: error.message });
  }
};

// 5. Cập nhật chuyến đi
exports.updateTrip = async (req, res) => {
  try {
    const updatedTrip = await prisma.trip.update({
      where: { id: parseInt(req.params.id) },
      data: req.body
    });
    res.json({ success: true, message: 'Trip updated successfully', data: updatedTrip });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Update failed', error: error.message });
  }
};

// 6. Xóa chuyến đi
exports.deleteTrip = async (req, res) => {
  try {
    await prisma.trip.delete({
      where: { id: parseInt(req.params.id) }
    });
    res.json({ success: true, message: 'Trip deleted successfully' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Deletion failed', error: error.message });
  }
};
