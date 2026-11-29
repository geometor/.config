---
name: geometor-construct
description: >-
  Model, prove, render, and cache exact symbolic geometric constructions in GEOMETOR
  using SymPy, geometor.model, Rational Trigonometry invariants, targeted DAG
  intersections, @proposition Given/Construct/Demonstrate workflows, and
  geometor.explorer SVG output.
---

# GEOMETOR Symbolic Construction Workflow (`geometor-construct`)

Authoritative runbook for authoring exact symbolic geometric models, constructive proofs, projective configurations, and triangle-center registries across `geometor/model`, `geometor/elements`, `geometor/etc`, `geometor/pappus`, `geometor/fundamentals`, `geometor/wildberger`, and `geometor/divine`.

---

## 1. Iron Law of 100% Exact Symbolic Algebra

Every coordinate, line coefficient, circle radius, conic equation, and geometric invariant in GEOMETOR **must remain 100% exact symbolic algebra** in SymPy ($\mathbb{Q}$, quadratic towers $\mathbb{Q}(\sqrt{d})$, golden field $\mathbb{Q}(\phi)$ with $\phi = \frac{1 + \sqrt{5}}{2}$, $\mathbb{Q}(\sqrt{\phi})$, or closed-form radical/cyclotomic extensions):

1. **Zero `sp.Float` Coordinates**:
   - **NEVER** pass Python `float` or `sp.Float` coordinates into `model.set_point(...)`, `spg.Point(...)`, `spg.Line(...)`, or `spg.Circle(...)`.
   - Use `int`, `sp.Integer`, `sp.Rational(p, q)`, `sp.sqrt(...)`, and exact algebraic expressions (`PHI = (1 + sp.sqrt(5)) / 2`).
   - Floating-point `.evalf()` is permitted **only** inside read-only numerical pre-filters, deterministic intersection sorting, viewport `limits()`, or final SVG pixel projection.
2. **Zero `super(Model, model).__setitem__` Bypasses**:
   - **NEVER** bypass `Model.__setitem__` validation or point/struct canonicalization via `super(Model, model).__setitem__(...)` or raw dict mutation. Always register primitives through `Model`'s public construction methods (`set_point`, `construct_line`, `construct_circle`, `construct_segment`, `construct_polygon`, `intersect`).
3. **`algebraic_field` & Radical Simplification Safety**:
   - **NEVER** pass raw fractional `sp.Pow` atoms (e.g., symbolic `(x**2 + 1)**sp.Rational(1, 2)` or un-normalized nested fractional powers) directly to `sp.polys.numberfields.algebraic_field` or `to_number_field`.
   - Compute line-line, line-circle, and circle-circle meets via closed-form Cramer's rule and radical-axis projection (`exact_intersect` / `model.intersect`) rather than SymPy's generic quartic `Ellipse.intersection` Gröbner-basis solver.

---

## 2. Targeted Construction DAG & `@proposition` Architecture

Avoid combinatorial point explosion by constructing explicit, minimal Directed Acyclic Graphs (DAGs):

1. **Targeted Intersections (`auto_intersect=False`)**:
   - Initialize constructive models with `Model(name=..., auto_intersect=False)` when modeling propositions, theorems, or triangle centers.
   - Explicitly declare only the intersections required by the proof or locus via `model.intersect(s1, s2, ...)` (with deterministic root selection such as `index`, orientation, or `exclude=[known_pt]`).
2. **Composable Subroutines (`model.subconstruction`)**:
   - Wrap classical helper constructions (equilateral poles, perpendicular bisector, midpoint, perpendicular drop, angle bisector, harmonic fourth) inside `with model.subconstruction(label=...):` (or `guide=True` structures) so ancestral parent links remain intact while keeping main construction steps uncluttered.
3. **3-Phase `@proposition` Contract (`Given` $\rightarrow$ `Construct` $\rightarrow$ `Demonstrate`)**:
   - Structure every proposition, lemma, or theorem verification in three explicit stages:
     - **`Given`**: Establish exact canonical starting elements (`classes=["given"]`), choosing clean rational/algebraic seed coordinates free of accidental degeneracies (e.g., scalene acute reference triangle for general triangle theorems).
     - **`Construct`**: Apply straightedge, compass, and projective operations (`construct_line`, `construct_circle`, `subconstruction`, `intersect`) assigning clean **alphanumeric point IDs without underscores** (`A`, `B`, `C`, `M1`, `P0`, `X1`) for 100% `geometor_interactive.js` compatibility.
     - **`Demonstrate`**: Prove every claimed geometric property symbolically (`sp.simplify(lhs - rhs) == 0`) via `model.assert_equal(...)`, `model.assert_collinear(...)`, `model.assert_concurrent(...)`, `model.assert_perpendicular(...)`, `model.assert_parallel(...)`, or `model.assert_harmonic(...)`, ending with `model.conclude(...)`.

---

## 3. Rational Trigonometry & Projective Invariants

Prefer polynomial Rational Trigonometry and projective invariants over transcendental functions (`acos`, `asin`, `atan2`):

- **Quadrance** ($Q(A, B) = (x_2 - x_1)^2 + (y_2 - y_1)^2$): Exact squared distance over the base field without introducing unnecessary square roots.
- **Spread** ($s(\ell_1, \ell_2) = \frac{(a_1 b_2 - a_2 b_1)^2}{(a_1^2 + b_1^2)(a_2^2 + b_2^2)}$): Exact rational measure of line inclination ($s = 0$ iff parallel, $s = 1$ iff perpendicular).
- **Cross-Ratio** ($(A, B; C, D) = \frac{\overline{AC}\cdot\overline{BD}}{\overline{BC}\cdot\overline{AD}}$): Exact projective invariant on lines and conics; $(A, B; C, D) = -1$ certifies a harmonic range, and $(A, B; C, D) \in \{\phi, \phi^{-1}, -\phi, -\phi^{-1}, \phi^2, \phi^{-2}\}$ certifies golden projectivity (`geometor.divine`).

---

## 4. Rendering (`geometor.explorer`) & Registry Caching

1. **Visual & Interactive Export**:
   - Render exact `Model` constructions through Explorer's canonical Python renderer (`geometor.explorer.render.render_model_svg` / `write_model_svg`) and browser runtime (`GeometorStage` + `geometor-svg.css`), using:
     - **Canonical Explorer 5-layer paint order (bottom → top)**: `[data-layer="graphics"]` → `[data-layer="highlights"]` → `[data-layer="elements"]` → `[data-layer="points"]` → `[data-layer="labels"]`.
     - **Dual-mode coordinate spaces**: `data-coord-space="math"` (Y-up Cartesian `-y`, Liang-Barsky clipped lines, 3-vertex midpoint `<path>` segments, 8-slot anti-crowding labels) for live/SymPy models, and `data-coord-space="pixel"` for calibrated archival print graphics.
     - **Zero inline `<script>` in `.svg` files** (only optional `application/json` model payloads) and unified `--geom-*` tokens (`given`, `guide`, `bisector`, `golden`, `result`) plus canonical `data-ref` attributes (`A`, `/ A B /`, `[ A B ]`, `( A B )`, `< A B C >`).
     - **MathJax v4 click-to-zoom** (`mathjax4_config` / `geometor-math.js`) everywhere — never load KaTeX or redefine `mathjax3_config` in `docsrc/conf.py`.
2. **`CenterSymbolicRegistry` & One-by-One Curation**:
   - Cache verified exact barycentric/trilinear/Cartesian expressions and construction metadata in `CenterSymbolicRegistry` (or the repository's JSON model cache) so downstream codex builds and video renders never recompute heavy symbolic reductions on the fly.
   - **Curate One Item at a Time**: Never batch-emit unverified placeholder scripts. For each proposition, triangle center (`X(n)`), or projective configuration:
     1. Construct in exact SymPy algebra.
     2. Verify all symbolic assertions to exact `0` via `pytest`.
     3. Render SVG and inspect visually (`view_file`) for framing, label clarity, and non-degeneracy.
     4. Wire into the `:layout: book` codex (`publish build`).
