# ez-fleet-inspection.html

A single-file fleet vehicle inspection app. No build step, no dependencies,
no backend — one `index.html` that runs in any modern browser and stores
records in the browser's local storage.

## Run it on localhost

```sh
git clone https://github.com/farikxom-oss/ez-fleet-inspection.html.git
cd ez-fleet-inspection.html
./serve.sh            # http://localhost:8000
./serve.sh 3000       # or pick your own port
```

`serve.sh` uses whatever you already have — `python3`, `python`, or `npx serve`.
You can also skip the server entirely and open `index.html` straight from disk;
everything works from `file://` too.

## What it does

- **Inspect** — a 34-point checklist across six groups (exterior, tires and
  brakes, lights, under the hood, cab, safety equipment). Mark each item
  Pass / Fail / N/A; a failed item requires a written description before the
  record can be saved.
- **Fleet** — the vehicle roster: plate, make and model, year, odometer, and
  the date and outcome of each vehicle's last inspection.
- **History** — every saved inspection, newest first, with its defect list.
  Export the whole dataset as JSON, or print a record to PDF.

Saving an inspection rolls the odometer reading forward onto the vehicle, and
an inspection passes only when nothing is marked Fail.

## Data

Everything lives in `localStorage` under `ez-fleet-inspection/v1`, so records
stay on the machine and in the browser that created them — clearing site data
erases them. Use **Export JSON** in History to keep a copy. The app ships with
three sample vehicles on first run; remove them from the Fleet tab.
