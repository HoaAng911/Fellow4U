const prisma = require('../lib/prisma');

exports.checkout = async (req, res) => {
  const { tripId, cardInfo } = req.body;
  
  try {
    // Kiểm tra xem tripId có tồn tại trong DB không
    const trip = await prisma.trip.findUnique({
      where: { id: parseInt(tripId) }
    });

    if (!trip) {
      return res.status(404).json({ success: false, message: 'Trip not found for payment' });
    }

    // Logic giả lập xử lý thanh toán
    console.log(`Processing payment for trip ${tripId} with card ending in ${cardInfo.cardNumber.slice(-4)}`);
    
    res.json({
      success: true,
      message: 'Payment processed successfully',
      transactionId: `TXN-${Date.now()}`
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Payment processing error', error: error.message });
  }
};
