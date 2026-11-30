# GEOMETOR

Exact symbolic geometry (`SymPy`), scholarly Digital Scriptorium editions (`GEOMETOR Press`), visual analysis, and machine reasoning (`/home/phi/PROJECTS/geometor`).

---

## 1. Guiding Mandates (Non-Negotiable)

1. **100% Exact Symbolic Precision (`geometor.model`)** *(runbook: `geometor-construct` skill)*:
   - Keep every coordinate, line, circle, conic, and intersection exact over $\mathbb{Q}$, $\mathbb{Q}(\sqrt{d})$, $\mathbb{Q}(\phi)$, or radical towers.
   - **Never** inject `float`/`sp.Float` into `Model`, bypass `Model.__setitem__` via `super(Model, model).__setitem__`, or pass raw fractional `sp.Pow` atoms to `algebraic_field`.
   - Build targeted DAGs (`Model(..., auto_intersect=False)` + `model.intersect(...)` + `model.subconstruction(...)`), `@proposition` (`Given` → `Construct` → `Demonstrate`), and Rational Trigonometry invariants (`quadrance`, `spread`, `cross_ratio`).
2. **Multimodal Scan Vision Over OCR** *(runbook: `scriptorium-codex` skill)*:
   - **Never** rely on `pdftotext`, `pypdf`, or embedded PDF OCR layers for transcription, structure, formulas, geometric notation, primes/subscripts, or Greek/Latin orthography. Inspect rendered 300 DPI scan images (`<NNNN>.png`) page-by-page via vision (`read_file`).
3. **Strict Content / Code Separation (`photon-platform/publish`)**:
   - Compile editions as `:layout: book` codices via `publish build` and vet scans via `publish folio` (never add per-repo Flask apps).
   - **Zero `.. py_file::` blocks in historical/philosophical editions**; executable Python constructions belong in constructive packages (`elements`, `pappus`, `etc`, `fundamentals`, `wildberger`).
4. **Unified SVG & MathJax v4 (`geometor.explorer`)** *(spec: `STANDARDS.md`)*:
   - Use `geometor.explorer.render` (`render_model_svg` / `write_model_svg`), 5-layer paint order (`graphics` → `highlights` → `elements` → `points` → `labels`), `--geom-*` tokens, zero inline `<script>` inside `.svg`, and MathJax v4 click-to-zoom (never KaTeX or `mathjax3_config`).
5. **Complete Canonical Capture, Folio-First Wiring, Inverted Art Plates & Hero Cards**:
   - Capture every treatise's complete canonical hierarchy (standalone English-first pages per chapter/proposition; source-folio provenance in frontmatter `:folios:` driving bottom-bar `nav.book-footer-folios` + GitHub PR provenance tables in `notes.rst`, avoiding inline `.. folio::` prose breaks).
   - Calibrate every geometric diagram as an interactive `.euclid-graphic` SVG (`<NNNN>.g<k>.svg`, `>= 95%` ink overlap) and prune superseded routine diagram PNGs (`publish_png: false`); reserve cropped raster plates (`publish_png: true` / `invert_png: true`, `:media_style: dark-plate`, `figure.archival-plate`) for genuine archival artwork, woodcuts, copperplates, and portraits. Wire `:g:`, `:eq:`, `:just:`, `.. enunciation::`, and `.. assertion::` **at the folio layer (`resources/<ed>/.../<NNNN>.rst`, vetted in `publish folio`) before deterministic `publish assemble`**.
   - List books on repo homepages (`docsrc/index.rst`) with unified `.. card:: <book>/index` + `:layout: hero` (backed by `:kicker:`, `:card_image:`, `:media_style:`, and `:featured:` Book Root metadata).
6. **Iron Law of Track Purity**:
   - **Original-language tracks (`-la`, `-el`, `-de`, `-fr`, `-it`)**: complete primary-source transcription — never brief paraphrases.
   - **English primary track (`-en` / `index.rst`)**: faithful direct translation in the author's own voice — **never** third-person meta-commentary (*"In Chapter I, Kepler states..."*).
   - **Summary & Notes (`-summary`, `-notes`, `commentary.rst`)**: house all synopses, editorial introductions, algebraic bridges, and cross-corpus commentary here.
7. **Unified Media Pipeline (`photon-platform/studio`)** *(runbook: `studio` skill)*:
   - Route `script.scr`, `2560x1440` QHD renders, Rclone archiving (`gdrive:PHOTON-MEDIA`), and YouTube uploads through `photon-platform/studio`. Keep master `.mp4`/`.wav` real and git-ignored (never `/home/phi/MEDIA` symlinks).

---

## 2. Ecosystem Architecture (65 Repositories + `.config`, `.github`)

Call `clerk_inspect(path)` or inspect `press/resources/shelf.yaml` for live per-repo status, versions, and stages.

| Series / Pillar | Repositories |
| :--- | :--- |
| **`Instrumenta & Machina`** *(Engines, Press, Formalisms, SEER & Portals)* | `model`, `explorer`, `press`, `catalog`, `codes`, `elementarium`, `seer`, `seer_navigator`, `seer_sessions`, `geometor.com`, `constructions`, `.config`, `.github` |
| **`Synthesis & Constructio`** *(Constructive, Synthetic, Projective & Catalogs)* | `elements`, `etc`, `fundamentals`, `wildberger`, `levels`, `polyhedra`, `trees`, `altshiller-court`, `casey`, `euler`, `feuerbach`, `lemoine`, `mascheroni`, `petersen`, `steiner`, `divine`, `gibert`, `heptadecagon`, `huntley`, `knott`, `livio`, `posamentier` |
| **`Fontes Geometrici`** *(Classical, Medieval & Renaissance Treatises)* | `euclid`, `apollonius`, `archimedes`, `heron`, `menelaus`, `nicomachus`, `pappus`, `ptolemy`, `fibonacci`, `cusa`, `piero`, `pacioli`, `durer`, `kepler`, `pascal`, `ceva`, `byrne` |
| **`Bibliotheca Noetica`** *(Philosophical, Epistemological & Axiomatic)* | `plato`, `aristotle`, `proclus`, `aquinas`, `hoenen`, `staudt`, `pasch`, `hilbert`, `klein`, `poincare`, `bertrand-russell` |
| **`Morphogenesis & Natura`** *(Living Geometry, Symmetry & Cosmogony)* | `phyllotaxis`, `thompson`, `hambidge`, `walter-russell` |

---

## 3. Agent Customizations & Workflow

- **Skills & Subagents (`.agents/`, synced via `clerk agents sync`)**:
  - `geometor-construct` / `geometer` (`geometor/.config`)
  - `publish`, `scriptorium-codex` / `publish` (`photon-platform/publish`)
  - `studio` / `studio` (`photon-platform/studio`)
  - `clerk-branch`, `clerk-rollup` / `clerk` (`photon-platform/clerk`)
- **Scope & Subagent Discipline**: When working on a specific repository from `geometor/`, read `<repo>/GEMINI.md` first, treat `<repo>/` as a strict write boundary (never edit sibling repos or shared platform tools unless asked), and delegate focused tasks to fresh-context subagents (`publish`, `geometer`, `studio`, `clerk`) scoped to that repository.
- **Offline Python 3.13 Gates**: run single prefix-matchable commands (`uv run --directory <repo> --no-sync pytest`, `ruff check --no-cache <repo>/src <repo>/tests`, `publish build --repo <repo>`, `clerk agents status`); use `/home/phi/PROJECTS/geometor/.venv/bin/python` for shared workspace packages.
- **Releases**: follow `clerk-branch` / `clerk-rollup` (bump `__version__`, update `CHANGELOG.rst` + `docsrc/log/`, rebuild `docs/`, merge to `main`, tag `vX.Y.Z`, push).
