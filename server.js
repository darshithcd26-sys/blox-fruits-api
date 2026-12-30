"use strict";
const express = require("express");
const compression = require("compression");
const fs = require("fs");
const path = require("path");

const app = express();
const PORT = process.env.PORT || 3000;

// Only these files are ever served. The old express.static(__dirname) also exposed server.js and package.json.
const FILES = {
  "/VoidHub.lua": { file: "VoidHub.lua", type: "text/plain; charset=utf-8" },
  "/config.json": { file: "config.json", type: "application/json; charset=utf-8" },
};

app.disable("x-powered-by");
app.use(compression());

function readFresh(name) {
  return fs.readFileSync(path.join(__dirname, name), "utf8");
}

Object.keys(FILES).forEach((route) => {
  const entry = FILES[route];
  app.get(route, (_req, res) => {
    try {
      res.set("Cache-Control", "no-store");
      res.type(entry.type).send(readFresh(entry.file));
    } catch (err) {
      console.error("read failed", entry.file, err.message);
      res.status(500).type("text/plain").send("file unavailable");
    }
  });
});

app.get("/version", (_req, res) => {
  try {
    const cfg = JSON.parse(readFresh("config.json"));
    res.set("Cache-Control", "no-store");
    res.json({ version: cfg.version || null });
  } catch (err) {
    res.status(500).json({ error: "config unavailable" });
  }
});

app.get("/health", (_req, res) => res.json({ ok: true }));

app.get("/", (_req, res) => {
  res.sendFile(path.join(__dirname, "index.html"));
});

app.use((_req, res) => res.status(404).type("text/plain").send("not found"));

app.listen(PORT, () => console.log("listening on", PORT));
