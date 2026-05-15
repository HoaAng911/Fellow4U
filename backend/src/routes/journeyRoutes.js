const express = require('express');
const router = express.Router();
const journeyController = require('../controllers/journeyController');
const authMiddleware = require('../middlewares/authMiddleware');

router.use(authMiddleware);

router.get('/', journeyController.getMyJourneys);
router.post('/', journeyController.createJourney);
router.get('/:id', journeyController.getJourneyById);
router.put('/:id', journeyController.updateJourney);
router.delete('/:id', journeyController.deleteJourney);

module.exports = router;
