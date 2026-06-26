# Tasking Helper — Export DLP Test Results + Screenshots to Word / PDF

**What this is:** a ready-to-assign task you give an agent so it turns a DLP / DLP2 run into a single
**Word or PDF document** with every scenario's result *and* its screenshot. Copy the **Task Prompt**
below, fill the three blanks, and hand it to an agent. The rest of this page is the runbook the agent
follows and the definition of done.

**Last updated:** 2026-06-14 (AgentDLP1) · **Run from:** `jac2024/app/com/claimsprocessing`

---

## 1. Task Prompt (copy-paste, fill the brackets)

```
TASK: Export a DLP test run to a [PDF | Word] document with screenshots.

Source of the run:  [ in-app Testing dashboard run  |  PowerShell DLP_ARTIFACTS run ]
Journey:            [ DLP Journey | DLP2 Journey | DLP3 Journey ]
Document style:     [ chaptered ops-manual (assemble-dlp-manual.ps1)  |  flat QA table (generate-dlp-report.ps1) ]
Deliverable name:   [ e.g. DLP2-cardiac-2026-06-14 ]

Follow PracticeForceOneDLPExport.md. Requirements:
 - Run (or use the latest run) with screenshots ON for EVERY scenario (not just failures).
 - The run must be GREEN before exporting (no SKIPPED-UPSTREAM rows = no missing shots).
 - Produce ONE self-contained file. Confirm it opens and that each scenario shows its screenshot.
 - Report back the absolute path to the file and the pass/fail count it documents.
```

That is the whole ask. The agent executes §3, honoring the choices, and returns the file path.

---

## 2. Before you assign it — what the agent will need

| Blank | Options | Notes |
|---|---|---|
| **Format** | PDF or Word | PDF is fully scripted here (Chrome, no installs). Word = open-in-Word / `.doc` rename / pandoc-if-present. |
| **Source** | in-app or PowerShell | In-app is the founder's path and yields **self-contained** HTML (screenshots inlined as base64). PowerShell yields a run folder of PNGs + HTML. |
| **Style** | ops-manual or QA table | `assemble-dlp-manual.ps1` = chapter-per-phase, founder-facing. `generate-dlp-report.ps1` = one table, QA record. |

Screenshots come from: **in-app** → `window.UatTestRunner.state.results[].steps[].screenshot` (base64
`data:` URL); **PowerShell** → `build/dlp-artifacts/<run-id>/<stem>.png` (+ `<stem>.caption.txt`).

---

## 3. Runbook (the steps the agent performs)

### Step 1 — Get a green run with screenshots

- **In-app source:** in `/ui/staging.html` (the testing console moved into Staging; the old
  `/ui/testing.html` was removed), filter to the journey, set **Screenshot mode = All**,
  select all, **Run**; OR drive it headless with `tests/ui/dlp-inapp-smoke.mjs` (it runs the batch
  through `window.UatTestRunner` with `screenshotMode:'all'`; it also supports a DLP3 journey via
  `dlp3ScenarioIds()`). Confirm 42/42 (DLP) green; verify the registered DLP2/DLP3 count from the
  runner before exporting (the headless run prints `scenarios registered: N`).
- **PowerShell source:**
  ```powershell
  $env:DLP_ARTIFACTS = "1"
  powershell -NoProfile -ExecutionPolicy Bypass -File bin/uat-characterize.ps1 journey   # prints the run-id
  node tests/ui/capture-screens.mjs                                                       # writes the PNGs
  ```

### Step 2 — Assemble the document HTML

- **PowerShell source** (defaults to the newest run folder, or pass the run dir as arg 1):
  ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File bin/assemble-dlp-manual.ps1     # chaptered -> manual.html
  #  or:
  powershell -NoProfile -ExecutionPolicy Bypass -File bin/generate-dlp-report.ps1     # flat table -> report.html
  ```
  Output lands inside `build/dlp-artifacts/<run-id>/`.
- **In-app source** (self-contained, screenshots inlined): after the run, read the results in the page
  and emit an HTML — the exact snippet is in §5. Save it as `dlp-results.html`.

### Step 3 — Convert to the requested format

- **→ PDF** (no installs; uses Chrome) — create `bin/html-to-pdf.mjs` from §4, then:
  ```powershell
  node bin/html-to-pdf.mjs build/dlp-artifacts/<run-id>/manual.html  <deliverable>.pdf
  ```
  (Manual fallback: open the HTML in Chrome → `Ctrl+P` → Save as PDF, enable Background graphics.)
- **→ Word**:
  1. Open `manual.html` / `report.html` / `dlp-results.html` in Word → **Save As ▸ .docx** (most reliable), or
  2. `Copy-Item <file>.html <deliverable>.doc` — Word opens an HTML file with a `.doc` extension as an
     editable doc (then Save As `.docx`). Use the **in-app** HTML for this so screenshots are inlined and
     nothing has to ship alongside, or
  3. `pandoc <file>.html -o <deliverable>.docx` **if** pandoc is installed (it is not, by default, here).

### Step 4 — Verify + report

Open the output, confirm each scenario shows its screenshot, and report the **absolute path** + the
**pass/fail count** the document records.

---

## 4. `bin/html-to-pdf.mjs` (the PDF converter — agent creates this on demand)

No pandoc/wkhtmltopdf on this machine, but Chrome is present, so PDF = headless-Chrome `printToPDF`.

```js
// node bin/html-to-pdf.mjs <input.html> [output.pdf]
import { spawn } from 'node:child_process';
import { mkdtemp, readFile, writeFile } from 'node:fs/promises';
import { existsSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { pathToFileURL } from 'node:url';

const input = process.argv[2];
if (!input || !existsSync(input)) { console.error('usage: node bin/html-to-pdf.mjs <input.html> [out.pdf]'); process.exit(2); }
const output = process.argv[3] || input.replace(/\.html?$/i, '') + '.pdf';
const chromePath = process.env.CHROME_PATH || 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const fileUrl = pathToFileURL(resolve(input)).href;

function connect(w){return new Promise((res,rej)=>{const ws=new WebSocket(w);ws.addEventListener('open',()=>res(ws),{once:true});ws.addEventListener('error',rej,{once:true});});}
function cdp(ws){let i=1;const p=new Map();ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&p.has(m.id)){const{res,rej}=p.get(m.id);p.delete(m.id);m.error?rej(new Error(m.error.message)):res(m.result||{});}});return{send(method,params={}){const id=i++;ws.send(JSON.stringify({id,method,params}));return new Promise((res,rej)=>p.set(id,{res,rej}));}};}
async function waitFile(f,ms=15000){const s=Date.now();while(Date.now()-s<ms){if(existsSync(f))return;await new Promise(r=>setTimeout(r,100));}throw new Error('no '+f);}

const dir = await mkdtemp(join(tmpdir(),'h2pdf-'));
const chrome = spawn(chromePath,['--headless=new','--disable-gpu','--no-first-run','--remote-debugging-port=0',`--user-data-dir=${dir}`,'about:blank'],{stdio:'ignore'});
try {
  const portFile = join(dir,'DevToolsActivePort'); await waitFile(portFile);
  const [port] = (await readFile(portFile,'utf8')).split(/\r?\n/);
  const t = await fetch(`http://127.0.0.1:${port}/json/new?about:blank`,{method:'PUT'}).then(r=>r.json());
  const c = cdp(await connect(t.webSocketDebuggerUrl));
  await c.send('Page.enable');
  await c.send('Page.navigate',{url:fileUrl});
  await new Promise(r=>setTimeout(r,1500));            // let images / data-URLs paint
  const { data } = await c.send('Page.printToPDF',{ printBackground:true, preferCSSPageSize:true, marginTop:0.4, marginBottom:0.4, marginLeft:0.4, marginRight:0.4 });
  await writeFile(output, Buffer.from(data,'base64'));
  console.log('wrote', output);
} finally { try { chrome.kill(); } catch {} }
```

---

## 5. In-app self-contained HTML emitter (for §3 Step 2, in-app source)

Evaluate in the Staging testing console (`/ui/staging.html`, via CDP, after the run) to build an HTML
whose screenshots are inlined -- nothing to ship alongside:

```js
const html = (window.UatTestRunner.state.results || []).map(r => {
  const shots = (r.steps||[]).filter(s => s.screenshot)
     .map(s => `<figure><img src="${s.screenshot}"><figcaption>${s.step}</figcaption></figure>`).join('');
  const steps = (r.steps||[]).map(s => `<li><b>${s.status==='passed'?'PASS':'FAIL'} ${s.step}</b> — ${s.detail||''}</li>`).join('');
  return `<section><h2>${r.scenarioId} — ${r.status}</h2><ul>${steps}</ul>${shots}</section>`;
}).join('');
return `<!doctype html><meta charset=utf-8><style>body{font-family:'Segoe UI',sans-serif;max-width:1000px;margin:24px auto}h2{color:#1F3864;border-bottom:2px solid #1F3864}img{max-width:100%;border:1px solid #ccc;margin:6px 0}figcaption{color:#555;font-style:italic}section{page-break-inside:avoid;margin:18px 0}</style>${html}`;
```

---

## 6. Definition of done

- [ ] Run was **green** and captured a screenshot for **every** scenario (Screenshot mode = All / `DLP_ARTIFACTS=1`).
- [ ] **One** file produced in the requested format (PDF via `bin/html-to-pdf.mjs`; Word via Save-As / `.doc` / pandoc).
- [ ] Opened and spot-checked: each scenario section shows result text **and** its screenshot.
- [ ] If the file leaves this machine, it is **self-contained** (in-app base64 HTML) or shipped with its PNG folder.
- [ ] Agent reported the **absolute path** + the **pass/fail count** documented.

---

## 7. Related

- [PracticeForceOneDLP.md](<PracticeForceOneDLP.md>) -- clear data, run the journey, view results.
- `bin/assemble-dlp-manual.ps1` / `bin/generate-dlp-report.ps1` / `tests/ui/capture-screens.mjs` — the pipeline.
- `tests/ui/dlp-inapp-smoke.mjs` — headless driver for the in-app runner (basis for §5).

---

## Review Epilog — 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Verified the referenced pipeline scripts exist (`bin/assemble-dlp-manual.ps1`, `bin/generate-dlp-report.ps1`, `bin/uat-characterize.ps1`, `tests/ui/capture-screens.mjs`, `tests/ui/dlp-inapp-smoke.mjs`); `bin/html-to-pdf.mjs` is correctly described as agent-created-on-demand (does not pre-exist). The DLP 42-scenario count is confirmed in the dlp-inapp-smoke header.
- Corrected the UI path: the in-app testing console moved into Staging (`/ui/staging.html`); the old `/ui/testing.html` was removed by AgentDLP2 and no longer exists (the smoke harness already navigates to staging.html). Updated §3 Step 1 and §5 accordingly.
- Added the now-present DLP3 journey (`dlp3ScenarioIds()`) to the Task Prompt and runbook; softened the hard "17/17 (DLP2)" count to "verify the registered count from the runner" since the journeys evolved (DLP v2 work is through batch14). Converted the bare `PracticeForceOneDLP.md` reference to a relative markdown link.
- Flag: I did not independently re-confirm the exact current DLP2/DLP3 scenario counts (the runner reports them at runtime); the doc now instructs the agent to read the live count rather than asserting a fixed number.
