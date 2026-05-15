const prisma = require('../lib/prisma');

// 1. Lấy danh sách hành trình của tôi
exports.getMyJourneys = async (req, res) => {
  try {
    const journeys = await prisma.journey.findMany({
      where: { userId: req.user.id },
      orderBy: { createdAt: 'desc' }
    });
    res.json({ success: true, data: journeys });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error fetching journeys', error: error.message });
  }
};

// 2. Tạo hành trình mới
exports.createJourney = async (req, res) => {
  const { title, location, date, images } = req.body;

  try {
    const journey = await prisma.journey.create({
      data: {
        title,
        location,
        date,
        images: images || [],
        userId: req.user.id
      }
    });
    res.json({ success: true, message: 'Journey created successfully', data: journey });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Creation failed', error: error.message });
  }
};

// 3. Xóa hành trình
exports.deleteJourney = async (req, res) => {
  try {
    const journey = await prisma.journey.findUnique({ where: { id: parseInt(req.params.id) } });

    if (!journey) {
      return res.status(444).json({ success: false, message: 'Journey not found' });
    }

    if (journey.userId !== req.user.id) {
      return res.status(403).json({ success: false, message: 'Unauthorized to delete this journey' });
    }

    await prisma.journey.delete({ where: { id: parseInt(req.params.id) } });
    res.json({ success: true, message: 'Journey deleted successfully' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Deletion failed', error: error.message });
  }
};

// 4. Chi tiết một hành trình
exports.getJourneyById = async (req, res) => {
  try {
    const journey = await prisma.journey.findUnique({
      where: { id: parseInt(req.params.id) }
    });

    if (!journey) {
      return res.status(404).json({ success: false, message: 'Journey not found' });
    }

    res.json({ success: true, data: journey });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error fetching journey', error: error.message });
  }
};

// 5. Cập nhật hành trình
exports.updateJourney = async (req, res) => {
  const { title, location, date, images } = req.body;
  try {
    const journey = await prisma.journey.findUnique({ where: { id: parseInt(req.params.id) } });

    if (!journey) {
      return res.status(404).json({ success: false, message: 'Journey not found' });
    }

    if (journey.userId !== req.user.id) {
      return res.status(403).json({ success: false, message: 'Unauthorized to update this journey' });
    }

    const updatedJourney = await prisma.journey.update({
      where: { id: parseInt(req.params.id) },
      data: {
        title: title || journey.title,
        location: location || journey.location,
        date: date || journey.date,
        images: images || journey.images
      }
    });

    res.json({ success: true, message: 'Journey updated successfully', data: updatedJourney });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Update failed', error: error.message });
  }
};
