import express from 'express';

const app = express();
const port = process.env.PORT || 3000;

app.get('/', (req, res) => {
  res.send({ Message: 'Hello from a container',
    services: 'hello node',
    pod: process.env.POD_NAME || 'unknown',
    time: new Date().toISOString(),

   });
});


app.get('/readyz', (req, res) => { res.send(200).send("ready"); });
app.get('/healthz', (req, res) => { res.send(200).send("Ok"); });

 
app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});