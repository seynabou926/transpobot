const express = require('express');
const router = express.Router();
const db = require('../db');

const GEMINI_KEY = process.env.GEMINI_API_KEY || 'AIzaSyAEnJ1Gv0DFvrQPhEPAjmuDdFW9KqHMwxU';

const SYSTEM_PROMPT = `Tu es TranspoBot, un assistant SQL expert pour une société de transport urbain.
Ta seule mission : transformer les questions en langage naturel en requêtes SQL valides.

BASE DE DONNÉES (MySQL) :
- vehicules(id, immatriculation, marque, modele, capacite, kilometrage, statut, date_mise_en_service)
  statut: 'actif' | 'maintenance' | 'hors_service'
- chauffeurs(id, nom, prenom, telephone, email, numero_permis, date_embauche, statut)
  statut: 'actif' | 'conge' | 'suspendu'
- lignes(id, nom, point_depart, point_arrivee, distance_km)
- tarifs(id, ligne_id, type_voyageur, prix)
- trajets(id, vehicule_id, chauffeur_id, ligne_id, date_heure_depart, date_heure_arrivee, statut, nb_passagers)
  statut: 'planifie' | 'en_cours' | 'termine' | 'annule'
- incidents(id, trajet_id, type_incident, description, date_incident, gravite, resolu)
  gravite: 'faible' | 'moyen' | 'grave'

RÈGLES STRICTES :
1. Génère UNIQUEMENT des requêtes SELECT (jamais INSERT, UPDATE, DELETE, DROP)
2. Réponds UNIQUEMENT en JSON avec ce format exact, sans texte avant ou après :
   { "sql": "SELECT ...", "explication": "..." }
3. Si la question n'est pas liée aux données, réponds :
   { "sql": null, "explication": "Je ne peux répondre qu'aux questions sur les véhicules, chauffeurs, trajets et incidents." }`;

router.post('/', async (req, res) => {
  const { question } = req.body;
  if (!question) return res.status(400).json({ error: 'Question manquante' });

  try {
    console.log('Clé Gemini utilisée:', GEMINI_KEY ? GEMINI_KEY.substring(0,10) + '...' : 'VIDE !');
    console.log('Question reçue:', question);

    const response = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${GEMINI_KEY}`,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          contents: [{ parts: [{ text: SYSTEM_PROMPT + '\n\nQuestion: ' + question }] }],
          generationConfig: { temperature: 0 }
        })
      }
    );

    const data = await response.json();
    console.log('Réponse Gemini:', JSON.stringify(data, null, 2));

    if (!data.candidates || data.candidates.length === 0) {
      const reason = data.error?.message || JSON.stringify(data);
      return res.status(500).json({ error: 'Gemini erreur : ' + reason });
    }

    const raw = data.candidates[0].content.parts[0].text;
    console.log('Texte Gemini:', raw);

    const clean = raw.replace(/```json|```/g, '').trim();

    let parsed;
    try {
      parsed = JSON.parse(clean);
    } catch(e) {
      return res.status(500).json({ error: 'JSON invalide : ' + clean });
    }

    if (!parsed.sql) {
      return res.json({ reponse: parsed.explication, sql: null, resultats: [] });
    }

    if (!parsed.sql.trim().toUpperCase().startsWith('SELECT')) {
      return res.status(403).json({ error: 'Requête non autorisée.' });
    }

    const [rows] = await db.query(parsed.sql);

    res.json({
      reponse: parsed.explication,
      sql: parsed.sql,
      resultats: rows,
      nb: rows.length
    });

  } catch (err) {
    console.error('Erreur:', err);
    res.status(500).json({ error: 'Erreur serveur : ' + err.message });
  }
});

module.exports = router;