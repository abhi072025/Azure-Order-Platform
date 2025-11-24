const express = require('express');
const app = express();
app.use(express.json());

app.post('/messages', (req, res) => {
  const { topic, message } = req.body;
  console.log('inventory got', topic, message);
  res.json({status: 'reserved'});
});

app.listen(80, () => console.log('inventory running on 80'));
