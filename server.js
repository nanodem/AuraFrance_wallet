const express = require('express');
const fs = require('fs');
const path = require('path');
const app = express();
const port = process.env.PORT || 8080;

app.get('/', (req, res) => {
  // If README.md exists, serve its contents as plain text
  const readmePath = path.join(__dirname, 'README.md');
  if (fs.existsSync(readmePath)) {
    const md = fs.readFileSync(readmePath, 'utf8');
    res.type('text/plain').send(md);
    return;
  }
  res.send('AuraFrance_wallet - default app running');
});

app.listen(port, () => {
  console.log(`Server listening on port ${port}`);
});
