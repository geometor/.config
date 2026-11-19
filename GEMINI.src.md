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

---

## 2. Workspace & Ecosystem Architecture (26 Repositories)

The `geometor` workspace comprises **26 interconnected repositories** organized into six thematic pillars:

### I. Symbolic Engine, Visualization & Proportion
* **[`model`](file:///home/phi/PROJECTS/geometor/model)**: Core symbolic geometry kernel (`Model` mixin architecture, closed-form `exact_intersect`, ancestral DAGs, serialization, and algebraic invariants).
* **[`explorer`](file:///home/phi/PROJECTS/geometor/explorer)**: Interactive web-based SVG visualization environment, CLI renderer, and theme-adaptive geometric SVG exporter.
* **[`divine`](file:///home/phi/PROJECTS/geometor/divine)**: Automated discovery engine scanning symbolic models for golden sections ($\phi$), harmonic ranges, and proportional chains.
* **[`fundamentals`](file:///home/phi/PROJECTS/geometor/fundamentals)**: Foundational axiomatic primers, elementary compass-and-straightedge constructions, and pedagogical codices.

### II. Constructive & Projective Geometry Canon
* **[`elements`](file:///home/phi/PROJECTS/geometor/elements)**: Computable dependency DAG (`G.1`–`G.601` G-Index), formal `.. signature::` / `.. step::` pseudocode, and exact symbolic `geometor.model` constructions for Euclid's *Elements*.
* **[`etc`](file:///home/phi/PROJECTS/geometor/etc)**: Semantic index, symbolic triangle-center constructor (`CenterSymbolicRegistry`), and Book Codex of Clark Kimberling's *Encyclopedia of Triangle Centers* (`X(1)`–`X(53144)`).
* **[`pappus`](file:///home/phi/PROJECTS/geometor/pappus)**: Exact projective geometry investigations from Pappus's *Synagoge* (Book VII) to Steiner configurations, harmonic conjugates, $\mathbb{Q}(\phi)$ projectivity, and Pascal's *Hexagrammum Mysticum*.
* **[`wildberger`](file:///home/phi/PROJECTS/geometor/wildberger)**: Rational Trigonometry (*Divine Proportions*) and Universal Geometry principles formalized via exact quadrance, spread, and polynomial laws in SymPy.

### III. Classical & Modern Geometric Treatises (Digital Scriptorium)
* **[`euclid`](file:///home/phi/PROJECTS/geometor/euclid)**: Folio-verified 3-volume Heath Edition of Euclid's *Elements* (`resources/heath/` $\rightarrow$ `docsrc/heath/`) with 831 calibrated interactive `.euclid-graphic` SVGs.
* **[`pacioli`](file:///home/phi/PROJECTS/geometor/pacioli)**: Digital synthesis, facsimile calibration, and multi-track translation codex of Luca Pacioli's *De Divina Proportione* (1509).
* **[`altshiller-court`](file:///home/phi/PROJECTS/geometor/altshiller-court)**: 2-track Book Codex of Nathan Altshiller-Court's *College Geometry* (1952) cross-referenced to Euclid, Pappus, and Kimberling's ETC.
* **[`hilbert`](file:///home/phi/PROJECTS/geometor/hilbert)**: Bilingual German/English Book Codex and axiomatic independence concordance of David Hilbert's *Grundlagen der Geometrie* (1899).

### IV. Noetic & Philosophical Foundations of Geometry
* **[`aristotle`](file:///home/phi/PROJECTS/geometor/aristotle)**: Synchronized Bekker Greek and Oxford English Book Codex of Aristotle's foundational *Loci Geometrici et Noetici* (*Posterior Analytics*, *Physics*, *Metaphysics*, *De Anima*).
* **[`proclus`](file:///home/phi/PROJECTS/geometor/proclus)**: Multi-track Book Codex and Friedlein citation concordance of Proclus Diadochus's *Commentary on the First Book of Euclid's Elements* (c. 470 CE).
* **[`aquinas`](file:///home/phi/PROJECTS/geometor/aquinas)**: Bilingual Latin/English Book Codex and concordance of St. Thomas Aquinas on mathematical science, *materia intelligibilis*, abstraction, and judgment (*judicium*).
* **[`hoenen`](file:///home/phi/PROJECTS/geometor/hoenen)**: Latin/English Book Codex and epistemological analysis of P. H. J. Hoenen S.J.'s *De Noetica Geometriae* (1954).
* **[`bertrand-russell`](file:///home/phi/PROJECTS/geometor/bertrand-russell)**: Scholarly Book Codex of Bertrand Russell's foundational treatises on geometry (*An Essay on the Foundations of Geometry*, 1897; *Principles of Mathematics* Part VI, 1903).

### V. Natural Systems, Cosmogony & Machine Reasoning
* **[`phyllotaxis`](file:///home/phi/PROJECTS/geometor/phyllotaxis)**: Botanical growth modeling, golden-angle divergence, parastichy lattices, and Fibonacci planar packing.
* **[`walter-russell`](file:///home/phi/PROJECTS/geometor/walter-russell)**: Digital Book Codex of Walter and Lao Russell's *Home Study Course* (1950–1952) paired with parametric 2D SVG chalkboard plates and interactive 3D wave-field models.
* **[`trees`](file:///home/phi/PROJECTS/geometor/trees)**: Hierarchical graph structures, genealogical trees, and constructive dependency visualization.
* **[`seer`](file:///home/phi/PROJECTS/geometor/seer)**: Multi-agent Python program-synthesis engine (`transform()`) for abstract visual reasoning challenges (ARC-AGI).
* **[`seer_navigator`](file:///home/phi/PROJECTS/geometor/seer_navigator)**: Textual TUI browser for inspecting `seer` reasoning trajectories, sessions, and solver metrics.
* **[`seer_sessions`](file:///home/phi/PROJECTS/geometor/seer_sessions)**: Empirical archive, session-mining toolkit, and diagnostic benchmarks across 8,500+ reasoning trials.

### VI. Platform & Workspace Infrastructure
* **[`.config`](file:///home/phi/PROJECTS/geometor/.config)**: Org-level workspace configuration, canonical engineering standards (`STANDARDS.md`, `AGENT_INSTRUCTIONS.md`), `geometor-construct` skill, and `geometer` agent.
* **[`.github`](file:///home/phi/PROJECTS/geometor/.github)**: Organization profile README, community health templates, and shared CI/CD workflows.
* **[`geometor.com`](file:///home/phi/PROJECTS/geometor/geometor.com)**: Central landing portal and cross-corpus gateway for the GEOMETOR ecosystem.

---

## 3. Agent Customizations (`.agents/` & `clerk agents`)

Workspace skills and subagents are version-controlled in their canonical tool repositories and linked into `/home/phi/PROJECTS/geometor/.agents/{skills,agents}` via `clerk agents sync`:

* **`geometor-construct`** / agent **`geometer`** (`geometor/.config`): Exact SymPy modeling, targeted `Model(..., auto_intersect=False)` DAGs, `@proposition` proofs, Rational Trigonometry, and `geometor.explorer` rendering.
* **`scriptorium-codex`** / agent **`scriptorium`** (`photon-platform/publish`): Multimodal folio scan transcription, `publish folio`, 4-step Ink-to-Vector `.euclid-graphic` SVG calibration, and `:layout: book` codex compilation.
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
