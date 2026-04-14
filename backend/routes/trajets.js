const express = require('express');
const router = express.Router();
const db = require('../db');

router.get('/', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT t.*, c.nom, c.prenom, v.immatriculation, l.nom as ligne
      FROM trajets t
      JOIN chauffeurs c ON t.chauffeur_id = c.id
      JOIN vehicules v ON t.vehicule_id = v.id
      JOIN lignes l ON t.ligne_id = l.id
      ORDER BY t.date_heure_depart DESC
      LIMIT 20
    `);
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;