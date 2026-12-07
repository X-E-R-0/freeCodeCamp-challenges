import express, { response } from "express";
import cors from "cors";

const app = express();

app.use(cors({ optionsSuccessStatus: 200 }));

app.use(express.static("public"));

app.get("/", (_req, res) => {
  res.sendFile(import.meta.dirname + "/views/index.html");
});

// Do not change code above this line

const options = {
    weekday: "short",
    day: "numeric",
    month: "short",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
    hour12: false,
    timeZoneName: "short"
  };

app.get("/api/", (request, response) => {
  console.log(request.url);
  const date = new Date();
  const date_string = date.toUTCString("en-GB", options);
  const obj = { "unix": date.getTime(), utf: date_string };
  console.log(obj);
  response.json(obj);
});

app.get("/api/:date", (request, response) => {
  console.log(request.params.date);
  try {
    let requested_date = request.params.date;
    if (Number(requested_date)) requested_date = Number(requested_date); 
    const date = new Date(requested_date);
    if (!date.getTime()) throw new Error();
    const date_string = date.toUTCString("en-GB", options);
    const obj = { "unix": date.getTime(), utc: date_string };
    console.log(obj);
    response.json(obj);
  } catch (error) {
    const obj = { error: "Invalid Date" };
    console.log(obj);
    response.json(obj);
  }
});

// Do not change code below this line

const PORT = 8000;
const listener = app.listen(PORT, function () {
  console.log("Your app is listening on port " + listener.address().port);
});
