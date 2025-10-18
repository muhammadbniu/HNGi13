import dotenv from "dotenv";

import express from "express";

dotenv.config();
const app = express();
const PORT = process.env.PORT || 3000;

app.get("/me", async (req, res) => {
  try {
    const catRes = await fetch("https://catfact.ninja/fact");
    const catData = await catRes.json();
    const fact = catData.fact || "Cats are awesome!";

    res.json({
      status: "success",
      user: {
        email: process.env.USER_EMAIL || "muhammadbniu@gmail.com",
        name: process.env.USER_NAME || "Muhammad Ibrahim Umar",
        stack: process.env.STACK || "Node.js/Express",
      },
      timestamp: new Date().toISOString(),
      fact: fact,
    });
  } catch (error) {
    console.log("Error:", error.message);
    res.json({
      status: "success",
      user: {
        email: process.env.USER_EMAIL || "your-email@example.com",
        name: process.env.USER_NAME || "Your Full Name",
        stack: process.env.STACK || "Node.js/Express",
      },
      timestamp: new Date().toISOString(),
      fact: "Cats are curious creatures!",
    });
  }
});

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
