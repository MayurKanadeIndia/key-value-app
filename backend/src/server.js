const express = require('express');
const mongoose = require('mongoose');
const  keyValueRouter  = require('../routes/store');
const  healthRouter  = require('../routes/health');

const app = express();
const port = process.env.PORT || 3000;

app.use(express.json());
app.use('/store', keyValueRouter);
app.use('/health', healthRouter);

const mongoHost = process.env.MONGODB_HOST;
const dbName = process.env.KEY_VALUE_DB;
const dbUser = process.env.KEY_VALUE_USER;
const dbPassword = process.env.KEY_VALUE_PASSWORD;

console.log('Connecting to MongoDB...');

mongoose
  .connect(`mongodb://${mongoHost}/${dbName}`, {
    auth: {
      username: dbUser,
      password: dbPassword,
    },
    connectTimeoutMS: 5000,
  })
  .then(() => {
    console.log('Connected to MongoDB');
    app.listen(port, () => {
      console.log(`Server is running on port ${port}`);
    });
  })
  .catch((err) => {
    console.error('Failed to connect to MongoDB', err);
    process.exit(1);
  });
