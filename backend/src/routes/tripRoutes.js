const express = require('express');
const router = express.Router();
const tripController = require('../controllers/tripController');
const authMiddleware = require('../middlewares/authMiddleware');

router.get('/', tripController.getAllTrips);
router.post('/', authMiddleware, tripController.createTrip);
router.get('/:id', tripController.getTripById);
router.put('/:id', authMiddleware, tripController.updateTrip);
router.delete('/:id', authMiddleware, tripController.deleteTrip);
router.post('/:id/like', authMiddleware, tripController.toggleLikeTrip);

module.exports = router;
