const express = require('express');

const keyValueRouter=express.Router();
const KeyValue = require('../src/models/keyValue');


keyValueRouter.post('/', async (req, res) => {
  const { key, value } = req.body;
  if(!key || !value) {
    return res.status(400).json({ error: 'Key and value are required' });
  }
  try {
     const existingKey = await KeyValue.findOne({ key });
    if (existingKey) {
      return res.status(400).json({ error: 'Key already exists' });
    }
    const newKeyValue = new KeyValue({ key, value });
    await newKeyValue.save();
    return res.status(201).json({ message: 'Key-value pair created successfully' });
  }catch (error) {
    console.error('Error creating key-value pair:', error);
    return res.status(500).json({ error: 'Internal Server Error' });
  }

  return res.send('creating key-value pair');
});

keyValueRouter.get('/:key', async (req, res) => {
  const { key } = req.params;
  try {
    const keyValue = await KeyValue.findOne({ key });
    if (!keyValue) {
      return res.status(404).json({ error: 'Key not found' });
    }
    return res.json({ key: keyValue.key, value: keyValue.value });
    
  }catch (error) {
    console.error('Error creating key-value pair:', error);
    return res.status(500).send('Internal Server Error');
  } 
});

keyValueRouter.put('/:key', (req, res) => {
  try {

  }catch (error) {
    console.error('Error creating key-value pair:', error);
    return res.status(500).send('Internal Server Error');
  }

  return res.json({ message: `updating value for key: ${req.params.key}` });
});
keyValueRouter.delete('/:key', (req, res) => {
  try {

  }catch (error) {
    console.error('Error creating key-value pair:', error);
    return res.status(500).send('Internal Server Error');
  }

  return res.json({ message: `deleting value for key: ${req.params.key}` });
});

module.exports = keyValueRouter;