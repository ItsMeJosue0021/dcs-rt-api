const express = require('express');
const researchController = require('../controllers/researchController');
const { requireAuth, requireRoles, requireCsrf } = require('../middleware/authMiddleware');

const router = express.Router();

router.post('/', requireAuth, requireRoles('admin', 'editor'), requireCsrf, researchController.createResearch);
router.get('/', requireAuth, researchController.getAllResearch);
router.delete('/:id', requireAuth, requireRoles('admin'), requireCsrf, researchController.deleteResearch);
router.put('/:id', requireAuth, requireRoles('admin', 'editor'), requireCsrf, researchController.updateResearch);

module.exports = router;
