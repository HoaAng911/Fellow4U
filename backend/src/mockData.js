const trips = [
  {
    id: "1",
    title: "Dragon Bridge Trip",
    location: "Da Nang, Vietnam",
    date: "Jan 30, 2020",
    time: "13:00 - 15:00",
    guideName: "Tuan Tran",
    imageUrl: "https://images.unsplash.com/photo-1559592442-9e54238a2916", // Thay thế asset bằng URL thật để dễ test
    guideImageUrl: "https://i.pravatar.cc/150?u=tuan",
    status: "Current",
    travelersCount: 2,
    fee: "$20.00",
    attractions: ["Ho Guom", "Ho Hoan Kiem", "Pho 12 Pho Kim Ma"],
    isGuideAssigned: true,
  },
  {
    id: "2",
    title: "Ho Guom Trip",
    location: "Hanoi, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Emmy",
    imageUrl: "https://images.unsplash.com/photo-1509030464152-c23848a21012",
    guideImageUrl: "https://i.pravatar.cc/150?u=emmy",
    status: "Next",
    travelersCount: 2,
    fee: "$20.00",
    attractions: ["Ho Guom", "Ho Hoan Kiem", "Pho 12 Pho Kim Ma"],
    isGuideAssigned: true,
  },
  {
    id: "3",
    title: "Ho Chi Minh Mausoleum",
    location: "Hanoi, Vietnam",
    date: "Feb 2, 2020",
    time: "8:00 - 10:00",
    guideName: "Emmy",
    imageUrl: "https://images.unsplash.com/photo-1555436169-20d9321f976d",
    guideImageUrl: "https://i.pravatar.cc/150?u=emmy",
    status: "Waiting",
    isGuideAssigned: false,
  },
];

const users = [
  {
    id: "1",
    username: "traveler1",
    password: "password123", // Trong thực tế phải hash bằng bcrypt
    fullName: "Nguyen Van A",
    role: "Traveler",
  },
];

module.exports = { trips, users };
