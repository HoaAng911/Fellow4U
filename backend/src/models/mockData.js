const trips = [
  // --- CURRENT TRIPS ---
  {
    id: 1,
    title: "Dragon Bridge Trip",
    location: "Da Nang, Vietnam",
    date: "Jan 30, 2020",
    time: "13:00 - 15:00",
    guideName: "Tuan Tran",
    imageUrl: "assets/images/dragonbrigde.jpg",
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Current",
    travelersCount: 2,
    fee: "$50",
    attractions: ["Dragon Bridge"],
    isGuideAssigned: true,
  },

  // --- NEXT TRIPS ---
  {
    id: 2,
    title: "Ho Guom Trip",
    location: "Hanoi, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Emmy",
    imageUrl: "assets/images/hoguom.png",
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Next",
    travelersCount: 1,
    fee: "$20",
    attractions: ["Hoan Kiem Lake"],
    isGuideAssigned: true,
  },
  {
    id: 3,
    title: "Ho Chi Minh Mausoleum",
    location: "Hanoi, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Emmy",
    imageUrl: "assets/images/van-mieu-quoc-tu-giam1.jpg", // Tạm dùng ảnh này
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Next",
    travelersCount: 1,
    fee: "$15",
    attractions: ["Lang Bac"],
    isGuideAssigned: true,
  },
  {
    id: 4,
    title: "Duc Ba Church",
    location: "Ho Chi Minh, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Waiting for offers",
    imageUrl: "assets/images/DucBaChurch.jpg",
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Next",
    travelersCount: 0,
    fee: "TBD",
    attractions: ["Notre Dame Cathedral"],
    isGuideAssigned: false,
  },

  // --- PAST TRIPS ---
  {
    id: 5,
    title: "Quoc Tu Giam Temple",
    location: "Hanoi, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Emmy",
    imageUrl: "assets/images/van-mieu-quoc-tu-giam1.jpg",
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Past",
    travelersCount: 1,
    fee: "$10",
    attractions: ["Temple of Literature"],
    isGuideAssigned: true,
  },
  {
    id: 6,
    title: "Dinh Doc Lap",
    location: "Ho Chi Minh, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Khai Ho",
    imageUrl: "assets/images/DucBaChurch.jpg", // Tạm dùng ảnh này nếu chưa có dinhdoclap.jpg
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Past",
    travelersCount: 1,
    fee: "$15",
    attractions: ["Independence Palace"],
    isGuideAssigned: true,
  },

  // --- WISHLIST ---
  {
    id: 7,
    title: "Melbourne - Sydney",
    location: "Australia",
    date: "Jan 30, 2020",
    time: "Full day",
    guideName: "Local Guide",
    imageUrl: "assets/images/anh7addphoto.jpg",
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Wishlist",
    price: "$600.00",
    duration: "3 days",
    likesCount: 1247,
  },
  {
    id: 8,
    title: "Hanoi - Ha Long Bay",
    location: "Vietnam",
    date: "Jan 30, 2020",
    time: "Full day",
    guideName: "Local Guide",
    imageUrl: "assets/images/anh6addphoto.jpg",
    guideImageUrl: "assets/images/tuantran.jpg",
    status: "Wishlist",
    price: "$300.00",
    duration: "3 days",
    likesCount: 1247,
  }
];

const users = [
  {
    id: 1,
    username: "traveler1",
    password: "password123",
    fullName: "Tuan Tran",
    role: "Traveler",
    email: "tuan.tran@fellow4u.com",
    avatarUrl: "assets/images/tuantran.jpg",
    bio: "I love exploring Vietnam and sharing my experiences!"
  }
];

const journeys = [
  {
    title: "A memory in Danang",
    location: "Danang, Vietnam",
    date: "Jan 20, 2020",
    likes: 234,
    images: [
      'assets/images/anh7addphoto.jpg',
      'assets/images/dragonbrigde.jpg',
      'assets/images/anh6addphoto.jpg'
    ],
  },
  {
    title: "Sapa in spring",
    location: "Sapa, Vietnam",
    date: "Feb 15, 2020",
    likes: 567,
    images: [
      'assets/images/anh5addphoto.jpg',
      'assets/images/DucBaChurch.jpg',
      'assets/images/van-mieu-quoc-tu-giam1.jpg'
    ],
  }
];

module.exports = { trips, users, journeys };
