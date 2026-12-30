# Void Hub API

Files in this repo (all in the repo root):

| File | What it is |
|---|---|
| `VoidHub.lua` | the script, served at `/VoidHub.lua` |
| `config.json` | settings the script reads at start, served at `/config.json` |
| `server.js` | Express server, serves only the files above plus `/`, `/version`, `/health` |
| `package.json` | dependencies (`express`, `compression`) |
| `index.html` | the page at `/` |

## Update the script
Replace `VoidHub.lua` in the repo, commit. Render redeploys; the next `loadstring(game:HttpGet(...))()` gets the new version.

## Change settings without touching the script
Edit `config.json` and commit:
- `attack.arg1` / `attack.arg2`: the two numbers sent with the game's `RE/RegisterAttack` call.
- `mobDatabase`: `null` keeps the built-in database. To replace it, give an array of rows with
  `Level, Name, Quest, QuestOrder, MobLocation ("x,y,z"), QuestGiverLocation ("x,y,z")`. If any row is invalid the whole array is ignored.
- `announcement`: shown as a notification when the script starts.
- `version`: shown in the Info tab.

## Check after deploy
- `https://blox-fruits-api-blji.onrender.com/health` returns `{"ok":true}`
- `https://blox-fruits-api-blji.onrender.com/config.json` returns the JSON
- `https://blox-fruits-api-blji.onrender.com/VoidHub.lua` returns the script text

Render's free plan puts the service to sleep when idle; the first request after a sleep can take about a minute.
