const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());
app.use(express.static('../frontend'));

// Routes
app.use('/api/vehicules', require('./routes/vehicules'));
app.use('/api/chauffeurs', require('./routes/chauffeurs'));
app.use('/api/trajets',    require('./routes/trajets'));
app.use('/api/incidents',  require('./routes/incidents'));
app.use('/api/stats',      require('./routes/stats'));
app.use('/api/chat',       require('./chatbot/ai'));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`✅ TranspoBot démarré sur http://localhost:${PORT}`);
});
