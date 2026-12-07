const express = require("express");
const app = express();
const port = 3000;

const profile = {
    name: "Camper Bot",
    hobbies: ["cycling", "boating", "guitar"],
    skills: ["JavaScript", "Node.js", "Express.js"]
};

app.get("/", (request, response) => {
    response.send("Welcome to Camper Bot's homepage!");
});

app.get("/hobbies", (request, response) => {
    response.send("I cycle, go boating, and play guitar.");
});

app.get("/skills", (request, response) => {
    response.send("JavaScript, Node.js, and Express.js!");
});

app.get("/api/profile", (request, response) => {
    response.send(profile);
});

app.listen(3000, () => {
    console.log("Server is running under http://localhost:", port);
});