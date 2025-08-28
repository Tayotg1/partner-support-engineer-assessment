const express = require("express");
const { Pool } = require("pg");
const fetch = require("node-fetch");

const app = express();
const port = 3000;

const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port: Number(process.env.DB_PORT),
});

app.get("/", (req, res) => res.send("App is running!"));

app.get("/health", async (req, res) => {
  try {
    await pool.query("SELECT 1");
    await fetch("https://www.google.com");
    res.status(200).send("OK - Database connected and internet access");
  } catch (err) {
    res.status(500).send("Error: " + err.message);
  }
});

app.get("/users", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM users");
    res.json(result.rows);
  } catch (err) {
    res.status(500).send("DB Query Error: " + err.message);
  }
});

app.listen(port, () => console.log(`Node.js app running on port ${port}`));
