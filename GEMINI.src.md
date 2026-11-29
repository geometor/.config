# GEOMETOR

An open-source initiative exploring geometry, nature, and logic through exact symbolic modeling, scholarly Digital Scriptorium editions, visual analysis, and machine reasoning.

---

## 1. Guiding Philosophy & Architectural Mandates

Geometry is the foundational architecture of form, proportion, and deductive reasoning. Unlike dynamic geometry systems that rely on floating-point approximations, **GEOMETOR is grounded in 100% exact symbolic algebra** using [SymPy](https://www.sympy.org/).

1. **100% Exact Symbolic Precision (`geometor.model`)**:
   - Every point, line, circle, conic, and intersection preserves its exact algebraic identity over $\mathbb{Q}$, $\mathbb{Q}(\sqrt{d})$, $\mathbb{Q}(\phi)$ ($\phi = \frac{1 + \sqrt{5}}{2}$), $\mathbb{Q}(\sqrt{\phi})$, or closed-form radical towers.
   - **Strict Prohibitions**: **Never** inject `float` or `sp.Float` coordinates into `Model`, **never** bypass `Model.__setitem__` validation via `super(Model, model).__setitem__`, and **never** pass raw fractional `sp.Pow` atoms directly to `algebraic_field`.
   - **Targeted DAGs & Constructive Proofs**: Use `Model(..., auto_intersect=False)` + explicit `model.intersect(...)` + `model.subconstruction(...)`, structured via `@proposition` (`Given` $\rightarrow$ `Construct` $\rightarrow$ `Demonstrate` with `model.assert_*` & `conclude`) and Rational Trigonometry invariants (`quadrance`, `spread`, `cross_ratio`).
2. **Iron Law of PDF & Folio Ingestion (Multimodal Scan Vision Over OCR)**:
   - Even when a scanned archival PDF embeds a hidden OCR text layer, **NEVER rely on `pdftotext`, `pypdf`, or OCR text extraction** to transcribe prose, ascertain semantic structure (headings, theorems, enunciation vs. analysis/construction/proof/discussion, marginalia, footnotes), or read mathematical formulas, geometric notation ($\triangle ABC$, $\angle AOB$), primes ($A'$, $B''$), subscripts ($M_1$, $X_n$), or polytonic Greek/Latin orthography.
   - Agents **MUST inspect rendered high-resolution page scan images (`<NNNN>.png` at 300 DPI) directly via multimodal vision (`view_file`) page-by-page** to establish semantic structure, verify every symbol and formula with 100% fidelity, and calibrate diagram bounding boxes and glyph labels.
3. **Strict Content / Code Separation & Book Codices (`photon-platform/publish`)**:
   - All scholarly editions and technical references compile as multi-track **Book Codices (`:layout: book`)** via `publish build` and review archival folios via `publish folio` (never spin up duplicate per-repo Flask apps).
   - **Zero Embedded `py_file` Scripts in Historical Editions**: Historical and philosophical codices (`euclid`, `proclus`, `aristotle`, `aquinas`, `pacioli`, `hoenen`, `hilbert`, `bertrand-russell`, `altshiller-court`) preserve faithful source texts, calibrated `.euclid-graphic` SVGs (`>= 95%` ink-overlap), and scholarly commentary—executable Python constructions live strictly in constructive packages (`elements`, `pappus`, `etc`, `fundamentals`, `wildberger`).
4. **Unified Media Pipeline (`photon-platform/studio`)**:
   - All video choreography (`script.scr`), native `2560x1440` QHD rendering (`slides` and `motion` modes), Rclone archiving (`gdrive:PHOTON-MEDIA`), and YouTube publishing run through `photon-platform/studio` (`<repo>/videos/STUDIO.md`). Master `.mp4`/`.wav` files remain real git-ignored local files—never `/home/phi/MEDIA` symlinks or FUSE mounts.
5. **Complete Canonical Book Capture (All Books, All Authors)**:
   - Every classical or modern treatise in the archive MUST capture the **complete canonical hierarchy** (every Book, Chapter, Definition, and Proposition—never cherry-picked selections), placing **each chapter or proposition on its own standalone web page** with **concise English-first titles**, synchronized tracks (`English · Original · Summary · Notes`), zero repeated translation boilerplate, and all archival provenance/witness metadata neatly housed in `*-notes.rst` (linked via `:folio:` badges and `.. folio::` directives).
6. **Paired Archival Bitmap Extraction & Calibrated Vectorization (All Original Drawings)**:
   - Every original woodcut, copperplate engraving, folding table, and geometric diagram across every author's folios MUST be captured via **both**:
     1. **Cropped, contrast-normalized archival bitmaps** (`<NNNN>.g<k>.png`) extracted directly from the 300-DPI scans and embedded via `.. picture::` (preserving original craftsmanship, captions, and click-to-zoom fidelity), AND
     2. **Calibrated interactive `.euclid-graphic` SVG vectorizations** (`<NNNN>.g<k>.svg`, 5 canonical layers, 3-vertex midpoint paths, theme-adaptive `--geom-*` variables, and `:g:` / `:eq:` hover wiring)—paired with interactive 3D models wherever treatises construct spatial polyhedra or planetary spheres.
7. **Iron Law of Track Purity (Authentic Authorial Voice & Complete Transcription — Zero Meta-Commentary on Primary Tracks)**:
   - **Original-Language Track (`-la`, `-el`, `-de`, `-fr`, `-it`, etc.)**: MUST be a faithful, complete primary-source transcription of the scanned witness—**NEVER** a 2-sentence synthetic paraphrase or abridgement.
   - **English Track (`-en` or primary `index.rst`)**: MUST be a faithful, direct translation (or verbatim public-domain English witness) spoken **in the author's own voice** (first-person prose, direct definitions, enunciations, constructions, and proofs). **NEVER** write third-person meta-commentary *about* the book (*"In Chapter I, Kepler states..."*, *"Here Mascheroni proves..."*, *"In Proposition 138, Pappus establishes..."*) on an English primary track.
   - **Summary & Notes Tracks (`-summary`, `-notes`, `commentary.rst`)**: ALL third-person synopses, editorial introductions, modern algebraic/symbolic bridges, historical context, and cross-corpus commentary belong strictly here—never mixed into the author's own text.

---

## 2. Workspace & Ecosystem Architecture (65+ Repositories)

The `geometor` workspace comprises **65 repositories** (plus `.config` and `.github`) organized around the **5 GEOMETOR Press series** (`geometor/press/resources/shelf.yaml`) and workspace infrastructure:

### I. `Instrumenta & Machina` — Symbolic Engine, Visualization, Press & Reasoning
* **Core Engine & Rendering**: [`model`](file:///home/phi/PROJECTS/geometor/model) (exact SymPy `Model` kernel, closed-form intersections, DAGs, invariants), [`explorer`](file:///home/phi/PROJECTS/geometor/explorer) (canonical SVG renderer, `GeometorStage`, MathJax v4 runtime, CLI/web app).
* **Publishing, Registry & Formalisms**: [`press`](file:///home/phi/PROJECTS/geometor/press) (GEOMETOR Press master shelf manifest, cover/print studio, lookbook, workspace census), [`catalog`](file:///home/phi/PROJECTS/geometor/catalog) (shared people/works/bibliography fallback registry), [`codes`](file:///home/phi/PROJECTS/geometor/codes) (formal geometric languages & syntax study), [`elementarium`](file:///home/phi/PROJECTS/geometor/elementarium) (passive optical archive & zero-context geometric bootstrap).
* **Machine Reasoning (SEER)**: [`seer`](file:///home/phi/PROJECTS/geometor/seer) (multi-agent Python program synthesis for ARC-AGI), [`seer_navigator`](file:///home/phi/PROJECTS/geometor/seer_navigator) (Textual TUI trajectory inspector), [`seer_sessions`](file:///home/phi/PROJECTS/geometor/seer_sessions) (empirical archive & benchmarks across 8,500+ trials).
* **Portals & Org Config**: [`geometor.com`](file:///home/phi/PROJECTS/geometor/geometor.com) (central landing portal), [`constructions`](file:///home/phi/PROJECTS/geometor/constructions) (constructions portal), [`.config`](file:///home/phi/PROJECTS/geometor/.config) (org standards, `GEMINI.src.md`, `geometor-construct` skill, `geometer` agent), [`.github`](file:///home/phi/PROJECTS/geometor/.github) (org profile & workflows).

### II. `Synthesis & Constructio` — Constructive, Synthetic, Projective & Catalogs
* **Computable & Axiomatic Canons**: [`elements`](file:///home/phi/PROJECTS/geometor/elements) (Euclid G-Index `G.1`–`G.601` DAG & SymPy constructions), [`etc`](file:///home/phi/PROJECTS/geometor/etc) (Kimberling's *Encyclopedia of Triangle Centers* + `CenterSymbolicRegistry`), [`fundamentals`](file:///home/phi/PROJECTS/geometor/fundamentals) (elementary constructions & Fred W. Seelig archive), [`wildberger`](file:///home/phi/PROJECTS/geometor/wildberger) (Rational Trigonometry & Universal Geometry), [`levels`](file:///home/phi/PROJECTS/geometor/levels) (exhaustive level constructions & emergent $\phi$), [`polyhedra`](file:///home/phi/PROJECTS/geometor/polyhedra) (exact Platonic/Archimedean/Keplerian polyhedra), [`trees`](file:///home/phi/PROJECTS/geometor/trees) (dependency & genealogical graphs).
* **Modern Synthetic & Compass/Straightedge Treatises**: [`altshiller-court`](file:///home/phi/PROJECTS/geometor/altshiller-court) (*College Geometry*), [`casey`](file:///home/phi/PROJECTS/geometor/casey) (*Sequel to Euclid*), [`euler`](file:///home/phi/PROJECTS/geometor/euler) (1765 Euler line memoir), [`feuerbach`](file:///home/phi/PROJECTS/geometor/feuerbach) (nine-point circle), [`lemoine`](file:///home/phi/PROJECTS/geometor/lemoine) (*Géométrographie*), [`mascheroni`](file:///home/phi/PROJECTS/geometor/mascheroni) (*La Geometria del Compasso*), [`petersen`](file:///home/phi/PROJECTS/geometor/petersen) (*Methods and Theories*), [`steiner`](file:///home/phi/PROJECTS/geometor/steiner) (1833 straightedge + fixed circle).
* **Proportion & Mathematical Catalogs**: [`divine`](file:///home/phi/PROJECTS/geometor/divine) (golden section & harmonic range discovery engine), [`gibert`](file:///home/phi/PROJECTS/geometor/gibert) (Catalogue of Triangle Cubics), [`heptadecagon`](file:///home/phi/PROJECTS/geometor/heptadecagon) (17-gon constructions), [`huntley`](file:///home/phi/PROJECTS/geometor/huntley), [`knott`](file:///home/phi/PROJECTS/geometor/knott), [`livio`](file:///home/phi/PROJECTS/geometor/livio), [`posamentier`](file:///home/phi/PROJECTS/geometor/posamentier).

### III. `Fontes Geometrici` — Classical, Medieval & Renaissance Treatises
* **Ancient Greek Canon**: [`euclid`](file:///home/phi/PROJECTS/geometor/euclid) (Heath 3-vol *Elements* & *Data*, 831+ calibrated SVGs), [`apollonius`](file:///home/phi/PROJECTS/geometor/apollonius) (*Conics*), [`archimedes`](file:///home/phi/PROJECTS/geometor/archimedes) (*Works* & *Method*), [`heron`](file:///home/phi/PROJECTS/geometor/heron) (*Metrica*, *Definitiones*, *Dioptra*), [`menelaus`](file:///home/phi/PROJECTS/geometor/menelaus) (*Sphaerica*), [`nicomachus`](file:///home/phi/PROJECTS/geometor/nicomachus) (*Introduction to Arithmetic*), [`pappus`](file:///home/phi/PROJECTS/geometor/pappus) (*Synagoge* Book VII & projective geometry), [`ptolemy`](file:///home/phi/PROJECTS/geometor/ptolemy) (*Almagest*).
* **Medieval, Renaissance & Visual Editions**: [`fibonacci`](file:///home/phi/PROJECTS/geometor/fibonacci) (*Practica Geometriae*), [`cusa`](file:///home/phi/PROJECTS/geometor/cusa) (*De Docta Ignorantia* & mathematical works), [`piero`](file:///home/phi/PROJECTS/geometor/piero) (*Libellus de Quinque Corporibus Regularibus*), [`pacioli`](file:///home/phi/PROJECTS/geometor/pacioli) (*De Divina Proportione*), [`durer`](file:///home/phi/PROJECTS/geometor/durer) (*Underweysung der Messung*), [`kepler`](file:///home/phi/PROJECTS/geometor/kepler) (*Mysterium Cosmographicum* & *Harmonices Mundi*), [`pascal`](file:///home/phi/PROJECTS/geometor/pascal) (*Essay pour les Coniques*), [`ceva`](file:///home/phi/PROJECTS/geometor/ceva) (*De Lineis Rectis*), [`byrne`](file:///home/phi/PROJECTS/geometor/byrne) (1847 color *Elements* & pointer-free visual grammar).

### IV. `Bibliotheca Noetica` — Philosophical, Epistemological & Axiomatic Foundations
* **Classical & Scholastic**: [`plato`](file:///home/phi/PROJECTS/geometor/plato) (*Loci Mathematici et Geometrici*), [`aristotle`](file:///home/phi/PROJECTS/geometor/aristotle) (*Loci Geometrici et Noetici*), [`proclus`](file:///home/phi/PROJECTS/geometor/proclus) (*Commentary on Book I*), [`aquinas`](file:///home/phi/PROJECTS/geometor/aquinas) (*materia intelligibilis* & mathematical science), [`hoenen`](file:///home/phi/PROJECTS/geometor/hoenen) (*De Noetica Geometriae*, 1954).
* **Modern Axiomatics & Projective Foundations**: [`staudt`](file:///home/phi/PROJECTS/geometor/staudt) (*Geometrie der Lage*), [`pasch`](file:///home/phi/PROJECTS/geometor/pasch) (*Vorlesungen über neuere Geometrie*), [`hilbert`](file:///home/phi/PROJECTS/geometor/hilbert) (*Grundlagen der Geometrie*), [`klein`](file:///home/phi/PROJECTS/geometor/klein) (*Erlanger Programm* & constructibility), [`poincare`](file:///home/phi/PROJECTS/geometor/poincare) (*Science and Hypothesis*), [`bertrand-russell`](file:///home/phi/PROJECTS/geometor/bertrand-russell) (*Foundations of Geometry* & *Principles* Part VI).

### V. `Morphogenesis & Natura` — Living Geometry, Dynamic Symmetry & Cosmogony
* [`phyllotaxis`](file:///home/phi/PROJECTS/geometor/phyllotaxis) (golden-angle divergence & Fibonacci packing), [`thompson`](file:///home/phi/PROJECTS/geometor/thompson) (D'Arcy Thompson's *On Growth and Form*), [`hambidge`](file:///home/phi/PROJECTS/geometor/hambidge) (*Dynamic Symmetry*), [`walter-russell`](file:///home/phi/PROJECTS/geometor/walter-russell) (*Home Study Course*, SVG chalkboard plates & 3D wave-field models).

---

## 3. Agent Customizations (`.agents/` & `clerk agents`)

Workspace skills and subagents are version-controlled in their canonical tool repositories and linked into `/home/phi/PROJECTS/geometor/.agents/{skills,agents}` via `clerk agents sync`:

* **`geometor-construct`** / agent **`geometer`** (`geometor/.config`): Exact SymPy modeling, targeted `Model(..., auto_intersect=False)` DAGs, `@proposition` proofs, Rational Trigonometry, and `geometor.explorer` rendering.
* **`scriptorium-codex`** / agents **`scriptorium`** & **`folio-curator`** (`photon-platform/publish`): Multimodal folio scan transcription, `publish folio`, lossless scan/link auditing, 4-step Ink-to-Vector `.euclid-graphic` SVG calibration, and `:layout: book` codex compilation.
* **`studio`** / agent **`studio`** (`photon-platform/studio`): 3-phase `script.scr` choreography, native `2560x1440` QHD slide/motion rendering, Rclone archiving, and YouTube broadcast.
* **`clerk-branch`** & **`clerk-rollup`** / agent **`clerk`** (`photon-platform/clerk`): Multi-repo git branching, Python 3.13 verification gates, changelog/version curation, and release tagging.

---

## 4. Development Workflows & Command Discipline

### Prefix-Matchable & Offline Sandbox Execution
* Keep every shell command single-purpose and prefix-matchable: **never** use `cd`, `&&`, `;`, `||`, `$(...)`, `env`, or `bash -c`.
* All Python runtimes and tools run on **Python 3.13** managed by `uv` (`~/.local/bin/uv`). Inside the offline terminal sandbox, always pass `--no-sync` (or invoke `/home/phi/PROJECTS/geometor/.venv/bin/python` directly):
  ```bash
  uv run --no-sync pytest
  ruff check src tests
  publish build
  clerk agents status
  ```
* Request `BypassSandbox: true` **only** for network operations (`uv sync`, `git push`, `git pull`) or host paths outside the workspace.

### Branching & Release Workflow (`clerk-branch` / `clerk-rollup`)
1. **Start Feature or Fix Branch**:
   ```bash
   git -C /home/phi/PROJECTS/geometor/<repo_name> switch main
   git -C /home/phi/PROJECTS/geometor/<repo_name> switch -c feature/<short-slug>
   ```
2. **Verify, Rollup & Release**:
   * Pass `uv run --no-sync pytest`, `ruff check src tests`, and `publish build`.
   * Bump `__version__` in `src/geometor/<pkg>/__init__.py`, update `CHANGELOG.rst`, and add a journal entry in `docsrc/log/` (when present).
   * Commit on branch, merge to `main`, tag `vX.Y.Z`, and push `origin main` + `vX.Y.Z`.
