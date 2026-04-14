const express = require('express');
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, '../frontend')));

app.use('/api/vehicules', require('./routes/vehicules'));
app.use('/api/chauffeurs', require('./routes/chauffeurs'));
app.use('/api/trajets', require('./routes/trajets'));
app.use('/api/incidents', require('./routes/incidents'));
app.use('/api/chat', require('./chatbot/ai'));

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`✅ TranspoBot démarré sur http://localhost:${PORT}`);
});