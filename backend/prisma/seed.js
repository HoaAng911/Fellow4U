const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();
const bcrypt = require('bcryptjs');
const { trips, users, journeys } = require('../src/models/mockData');

async function main() {
  console.log('Start seeding...');

  // 1. Xóa sạch dữ liệu cũ
  await prisma.journey.deleteMany();
  await prisma.trip.deleteMany();
  await prisma.user.deleteMany();

  // 2. Đổ dữ liệu Users (Kèm mã hóa mật khẩu)
  const salt = await bcrypt.genSalt(10);
  const hashedPassword = await bcrypt.hash('password123', salt);

  for (const u of users) {
    const user = await prisma.user.create({
      data: {
        username: u.username,
        password: hashedPassword,
        fullName: u.fullName,
        role: u.role,
        email: u.email,
        bio: u.bio,
        avatarUrl: u.avatarUrl
      },
    });
    console.log(`Created user: ${user.username}`);

    // 3. Đổ dữ liệu Journeys cho mỗi User (Sử dụng dữ liệu crawled)
    for (const j of journeys) {
      await prisma.journey.create({
        data: {
          title: j.title,
          location: j.location,
          date: j.date,
          likes: j.likes,
          images: j.images,
          userId: user.id
        }
      });
    }
  }

  // 4. Đổ dữ liệu Trips
  for (const t of trips) {
    await prisma.trip.create({
      data: {
        title: t.title,
        location: t.location,
        date: t.date,
        time: t.time,
        guideName: t.guideName,
        imageUrl: t.imageUrl,
        guideImageUrl: t.guideImageUrl,
        status: t.status,
        travelersCount: t.travelersCount,
        fee: t.fee,
        attractions: t.attractions,
        isGuideAssigned: t.isGuideAssigned,
      },
    });
  }

  console.log('Seeding finished.');
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
