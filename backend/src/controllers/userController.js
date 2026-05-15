const prisma = require('../lib/prisma');

// 1. Lấy thông tin cá nhân (Dựa trên JWT)
exports.getProfile = async (req, res) => {
  try {
    const user = await prisma.user.findUnique({
      where: { id: req.user.id },
      select: {
        id: true,
        username: true,
        fullName: true,
        email: true,
        bio: true,
        avatarUrl: true,
        role: true,
      }
    });

    if (!user) {
      return res.status(404).json({ success: false, message: 'User not found' });
    }

    res.json({ success: true, data: user });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error fetching profile', error: error.message });
  }
};

// 2. Cập nhật thông tin cá nhân
exports.updateProfile = async (req, res) => {
  const { fullName, bio, avatarUrl, email } = req.body;

  try {
    const updatedUser = await prisma.user.update({
      where: { id: req.user.id },
      data: {
        fullName,
        bio,
        avatarUrl,
        email
      }
    });

    res.json({ success: true, message: 'Profile updated successfully', data: updatedUser });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Update failed', error: error.message });
  }
};
