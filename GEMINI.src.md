# GEOMETOR

An open-source initiative exploring geometry, nature, and logic through symbolic modeling, visual analysis, and machine reasoning.

---

## 1. Guiding Philosophy & Mathematical Foundations

Geometry is the foundational architecture of form, proportion, and reasoning. Unlike traditional dynamic geometry tools (such as GeoGebra) that rely on floating-point approximations, **GEOMETOR is grounded in exact symbolic algebra** using [SymPy](https://www.sympy.org/).

* **Exact Symbolic Precision**: Every point, line, circle, and intersection preserves its exact algebraic identity ($\sqrt{2}$, $\sqrt{3}$, exact polynomial roots) rather than numeric approximations.
* **The Divine Proportion**: A central motivation is the exploration of the golden ratio:
  $$\phi = \frac{1 + \sqrt{5}}{2} \approx 1.6180339887...$$
* **Constructive Geometry**: Modeling classical compass-and-straightedge constructions as directed acyclic graphs (DAGs) tracking ancestral dependencies from initial points to derived intersections.
* **Automated Discovery**: Systematic analysis of constructions to uncover emergent harmonic ranges, golden sections, and dynamic symmetries.

---

## 2. Workspace & Ecosystem Architecture

The `geometor` workspace comprises 18 interconnected repositories structured into five thematic pillars:

### I. Symbolic Engine & Exploration
* **[`model`](file:///home/phi/PROJECTS/geometor/model)**: Core symbolic geometry engine. Modular mixin architecture defining exact points, lines, circles, intersections, and polynomial relationships.
* **[`explorer`](file:///home/phi/PROJECTS/geometor/explorer)**: Interactive visualization environment with a web-based SVG canvas, CLI, and animation export.
* **[`divine`](file:///home/phi/PROJECTS/geometor/divine)**: Analysis engine that scans models to identify golden sections, harmonic ranges, and proportional relationships.

### II. Machine Intelligence & Reasoning
* **[`seer`](file:///home/phi/PROJECTS/geometor/seer)**: Multi-agent program synthesis system designed for abstract visual reasoning challenges (ARC-AGI). Synthesizes verifiable Python programs (`transform()`) rather than guessing matrices.
* **[`seer_navigator`](file:///home/phi/PROJECTS/geometor/seer_navigator)**: Terminal UI (Textual) datatable browser for inspecting reasoning trajectories, sessions, and solver steps.
* **[`seer_sessions`](file:///home/phi/PROJECTS/geometor/seer_sessions)**: Longitudinal archive and empirical retrospective across 8,514 trial runs, session mining scripts, and diagnostic benchmarks.

### III. Classical Canon & Historical Reconstructions
* **[`elements`](file:///home/phi/PROJECTS/geometor/elements)**: Computational reconstruction of Euclid's *Elements*, mapping propositional logic and construction DAGs.
* **[`euclid`](file:///home/phi/PROJECTS/geometor/euclid)**: Text extraction, semantic tagging, and color geometry integration (Oliver Byrne's 1847 edition).
* **[`pacioli`](file:///home/phi/PROJECTS/geometor/pacioli)**: Digital synthesis and translation of Luca Pacioli's *De Divina Proportione* (1509).
* **[`pappus`](file:///home/phi/PROJECTS/geometor/pappus)**: Investigations into projective geometry theorems and harmonic cross-ratios from Pappus of Alexandria.
* **[`hoenen`](file:///home/phi/PROJECTS/geometor/hoenen)**: Translation and analysis of P. H. J. Hoenen S.J.'s *De Noetica Geometriae*, studying epistemological foundations of geometric cognition.

### IV. Natural Patterns & Systems
* **[`phyllotaxis`](file:///home/phi/PROJECTS/geometor/phyllotaxis)**: Investigation of botanical growth, golden angles, Fibonacci spirals, and optimal planar packing.
* **[`fundamentals`](file:///home/phi/PROJECTS/geometor/fundamentals)**: Foundational axioms, pedagogical resources, and axiomatic primers.
* **[`trees`](file:///home/phi/PROJECTS/geometor/trees)**: Tree structures, hierarchical graphs, and dependency tracking.

### V. Platform & Workspace Infrastructure
* **[`.config`](file:///home/phi/PROJECTS/geometor/.config)**: Org-level configuration, workspace definitions, deployment automation, and instructions.
* **[`.github`](file:///home/phi/PROJECTS/geometor/.github)**: Organization profile README, community health templates, and shared workflows.
* **[`geometor.com`](file:///home/phi/PROJECTS/geometor/geometor.com)**: Central documentation and landing portal.
* **[`etc`](file:///home/phi/PROJECTS/geometor/etc)**: Auxiliary experiments, utilities, and scratch investigations.

---

## 3. Workspace Layout & Package Structure

```
geometor/
├── .config/            # Org-level repo: configs, deploy scripts, canonical docs
├── .github/            # Org-level repo: profile README and GitHub workflows
├── pyproject.toml      # Root uv workspace definition
├── uv.lock             # Unified dependency lockfile
├── GEMINI.md           # Workspace guide (symlinked to .config/GEMINI.src.md)
├── AGENT_INSTRUCTIONS.md
├── STANDARDS.md
├── CONTRIBUTING.md
├── todos/              # Org-level roadmap and initiatives
└── <repo_name>/        # Individual repositories
    ├── pyproject.toml
    ├── src/geometor/<repo_name>/   # Namespace package
    ├── docsrc/                     # Sphinx RST documentation source
    ├── demos/                      # Standalone runnable scripts
    ├── README.rst
    └── CHANGELOG.rst
```

---

## 4. Development Workflows & Commands

### UV Workspace Management
* **Synchronize Environment**:
  ```bash
  uv sync
  ```
* **Run in Workspace Environment**:
  ```bash
  uv run python <script.py>
  uv run pytest
  ```

### Documentation (Sphinx & Photon Platform)
* Documentation across repos uses Sphinx with the `photon_platform.publish` theme.
* **Build Docs for a Repository**:
  ```bash
  cd <repo_name>
  sphinx-build -b html docsrc docs
  ```

### Branching & Release Workflow
1. **New Feature/Fix**:
   ```bash
   cd /home/phi/PROJECTS/geometor/<repo_name>
   git checkout main && git pull origin main
   git checkout -b <branch_name>
   ```
2. **Release Process**:
   * Bump version in `src/geometor/<repo_name>/__init__.py`.
   * Add entry in `CHANGELOG.rst`.
   * Commit: `git commit -am "chore: bump version to X.Y.Z"`
   * Merge to main, tag `git tag vX.Y.Z`, and push with tags: `git push origin main --tags`.
