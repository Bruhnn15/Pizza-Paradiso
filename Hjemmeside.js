const express = require("express");
const fs = require("fs");
const path = require("path");

const app = express();
const port = 3000;
const publicDir = path.join(__dirname, "public");
const clients = new Set();

function triggerReload() {
  console.log("Live reload event triggered");

  for (const client of clients) {
    client.write("event: reload\ndata: reload\n\n");
  }
}

function startFileWatcher() {
  fs.watch(publicDir, { recursive: true }, (eventType, filename) => {
    if (!filename || filename.endsWith(".tmp") || filename.endsWith(".swp")) {
      return;
    }

    triggerReload();
  });
}

function injectLiveReload(html) {
  return html.replace(
    "</body>",
    `
      <script>
        const source = new EventSource("/__livereload");
        source.addEventListener("reload", () => location.reload());
        source.onerror = () => source.close();
      </script>
    </body>`
  );
}

app.use(express.json());

app.get("/__livereload", (req, res) => {
  res.setHeader("Content-Type", "text/event-stream");
  res.setHeader("Cache-Control", "no-cache, no-transform");
  res.setHeader("Connection", "keep-alive");
  res.flushHeaders?.();

  clients.add(res);

  req.on("close", () => {
    clients.delete(res);
  });
});

app.get("/", (req, res) => {
  const indexPath = path.join(publicDir, "Index.html");

  fs.readFile(indexPath, "utf8", (err, html) => {
    if (err) {
      return res.status(500).send("Could not read Index.html");
    }

    res.send(injectLiveReload(html));
  });
});

app.get("/Index.html", (req, res) => {
  const indexPath = path.join(publicDir, "Index.html");

  fs.readFile(indexPath, "utf8", (err, html) => {
    if (err) {
      return res.status(500).send("Could not read Index.html");
    }

    res.send(injectLiveReload(html));
  });
});

app.use(express.static(publicDir));

startFileWatcher();

app.listen(port, () => {
  console.log(`Example app listening on port ${port}!`);
});

