# Project Standards

This document outlines the engineering standards and patterns for the `geometor` project. These standards ensure consistency, maintainability, and high-quality documentation across all repositories, with `geometor.model` serving as the reference implementation.

## Architecture: Mixin Pattern

For core libraries and complex objects, avoid massive single classes. Use a **Mixin Architecture**.

### Rules
1.  **Modular Mixins**: Group related functionality into Mixin classes (e.g., `PointsMixin`, `LinesMixin`).
2.  **Composition**: The main class (e.g., `Model`) should inherit from all Mixins.
3.  **State Management**: Mixins should operate on `self` and assume the existence of shared state (e.g., `self.points`, `self.log`) provided by the main class or other Mixins.
4.  **File Structure**: Each Mixin should reside in its own file, named after the functionality (e.g., `points.py`, `lines.py`).

### Example

**`points.py`**
```python
"""
Points Mixin module.
"""
from __future__ import annotations
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from .model import Model

class PointsMixin:
    """
    Mixin for Model class containing point-related functionality.
    """
    
    def set_point(self, x: float, y: float) -> None:
        # ... implementation ...
        pass
```

**`model.py`**
```python
"""
Main Model module.
"""
from __future__ import annotations
from .points import PointsMixin
from .lines import LinesMixin

class Model(dict, PointsMixin, LinesMixin):
    """
    Main Model class for the application.
    """
    def __init__(self) -> None:
        super().__init__()
        # ... initialization ...
```

## Type Hinting & Imports (Python 3.13+)

We utilize modern Python type hinting features.

1.  **Future Annotations**: Always include `from __future__ import annotations` as the **very first executable line** of the file (immediately after the module docstring).
    *   *Correct*:
        ```python
        """Module docstring."""
        from __future__ import annotations
        import sys
        ```
    *   *Incorrect*:
        ```python
        import sys
        from __future__ import annotations
        ```
2.  **Built-in Generics**: Use standard collection types for hinting.
    *   *Good*: `list[str]`, `dict[str, int]`, `tuple[int, ...]`, `type[Model]`
    *   *Bad*: `typing.List`, `typing.Dict`, `typing.Type`
3.  **Union Operator**: Use `|` for unions and optional types.
    *   *Good*: `int | str`, `str | None`
    *   *Bad*: `typing.Union[int, str]`, `typing.Optional[str]`
4.  **Self Type**: Use `typing.Self` for methods returning an instance of the class.
5.  **Circular Imports**: Use `if TYPE_CHECKING:` blocks to import the main class for type hinting within Mixins.
6.  **Explicit Exports**: In `__init__.py`, explicitly define `__all__` to control the public API.
7.  **No Star Imports**: Do not use `from module import *`.

## Documentation

We adopt a **Type Hints First** approach, utilizing **Google Style** docstrings.

### Core Principles
1.  **Type Hints are Mandatory**: All function arguments and return values must be typed.
2.  **Self-Documenting Names**: Variable and function names should describe their purpose clearly.
3.  **Minimalism**: If the type signature and name explain the function, a docstring is optional. Do not state the obvious.
4.  **Google Style**: When a docstring is required, use the [Google Python Style Guide](https://google.github.io/styleguide/pyguide.html#38-comments-and-docstrings).

### Module Level
Every file **must** have a top-level docstring summarizing its contents.

**`__init__.py` Specifics**:
-   Do **not** use explicit title headings (e.g., `My Module\n=========`).
-   Use Sphinx cross-references (`:class:`, `:func:`, `:mod:`) to link to exported members.
-   Keep it concise; let the `README.rst` handle the broad overview.

### Class Level
Classes should have a docstring immediately following the definition. If it is a Mixin, explicitly state: "Mixin for [Parent] class containing [Functionality]."

### Function/Method Level

#### The "Type Hints First" Rule
**✅ Good (Simple - No Docstring needed):**
```python
def get_area(self) -> float:
    return self.radius ** 2 * math.pi
```

#### When to use Full Docstrings
Use a full Google Style docstring when:
1.  **Behavior is conditional** (e.g., "If guide is True...").
2.  **Side Effects occur** (e.g., "Adds the point to the global index").
3.  **Arguments are ambiguous** (e.g., `*args`, `**kwargs` or specific constraints like "must be non-zero").
4.  **Exceptions are raised**.

**Structure:**
```python
def construct_line(
    self,
    pt_1: spg.Point,
    pt_2: spg.Point,
    classes: list[str] | None = None,
    ID: str = "",
    guide: bool = False
) -> spg.Line:
    """
    Constructs a Line from two points and adds it to the Model.

    If the line already exists, the existing line is returned and updated.

    Args:
        pt_1: The start point.
        pt_2: The end point.
        classes: CSS-style classes for rendering.
        ID: A unique identifier.
        guide: If True, excluded from intersection calculations.

    Returns:
        The sympy Line object created or retrieved.

    Raises:
        TypeError: If pt_1 or pt_2 are not valid Geometry objects.
    """
```

## Sphinx and AutoAPI Configuration

We use `sphinx-autoapi` for generating API documentation.

### Namespace Packages
For namespace packages (e.g., `src/geometor/model`), configure `conf.py` to dynamically find the package root from `pyproject.toml`.

### Inherited Members
To document methods inherited from Mixins:
1.  Enable `inherited-members` in `autoapi_options`.
2.  Ensure namespace configuration allows AutoAPI to resolve Mixin references.

```python
autoapi_options = [
    "members",
    "undoc-members",
    "show-inheritance",
    "show-module-summary",
    "special-members",
    "imported-members",
    "inherited-members",
]
```

## Testing

1.  **Unit Tests**: Tests must cover the public API methods exposed by Mixins.
2.  **Serialization**: Ensure `save` and `load` methods are tested and compatible with any architectural changes.

## SVG Rendering & MathJax Standards

`geometor/explorer` is the **single source of truth** for geometric SVG rendering, styling, and browser interaction across GEOMETOR and PHOTON Platform (`publish`, `studio`, `clerk`):

1.  **Canonical Python Renderer**: Use `geometor.explorer.render.render_model_svg` / `write_model_svg` (never write ad-hoc per-repo SVG string emitters).
2.  **Dual-Mode `GeometorStage` (`geometor-stage.js`)**:
    -   Live `Model` constructions render in Cartesian Y-up math space (`data-coord-space="math"`, explicit `-y`, Liang-Barsky infinite lines, 3-vertex midpoint `<path>` segments, 8-slot anti-crowding labels, `non-scaling-stroke`).
    -   Calibrated archival/print `.euclid-graphic` plates retain flexible pixel-space rendering (`data-coord-space="pixel"`) while adopting shared pan/zoom, toolbar, fullscreen, ticks, and highlight states.
3.  **Canonical Explorer 5-Layer Paint Order (bottom → top)**:
    -   `[data-layer="graphics"]` (`#graphics`) → `[data-layer="highlights"]` (`#highlights`) → `[data-layer="elements"]` (`#elements`) → `[data-layer="points"]` (`#points`) → `[data-layer="labels"]` (`#labels`).
4.  **Unified `--geom-*` CSS (`geometor-svg.css`)**: All themes (`dark`, `light`, `parchment`, `print`, `broadcast`) derive from `geometor-svg.css`.
5.  **Zero Inline `<script>` in `.svg` Files**: Never embed executable JavaScript inside `.svg` assets (only optional `<script type="application/json" class="geometor-model-data">` payloads).
6.  **MathJax v4 Click-to-Zoom Everywhere**: Standardize on MathJax v4 (`geometor-math.js` / `photon_platform.publish.global_conf.mathjax4_config`) with `zoom: 'Click'`, `zscale: '200%'`, collapsible complexity, and line-breaking. Never load KaTeX and never override `mathjax3_config` in `docsrc/conf.py`. Keep hover cards/HUDs lightweight and unpinned; click-to-zoom lives on persistent equations (sidebar tables, codex prose, inspectors).

## Repository Structure & Release Process

### Standard Structure
All `geometor` repositories should follow this layout:
-   `src/geometor/<package>/`: Source code (namespace package).
-   `src/geometor/<package>/__init__.py`: Contains `__version__`.
-   `CHANGELOG.rst`: RST-formatted changelog.
-   `README.rst`: Project overview and usage.
-   `pyproject.toml`: Build configuration and dependencies.

### Release Workflow
To release a new version:

1.  **Update Version**: Increment `__version__` in `src/geometor/<package>/__init__.py`.
2.  **Update Changelog**: Add a new section in `CHANGELOG.rst` with the version number and a list of changes.
3.  **Commit**: Commit these changes (e.g., `chore: bump version to x.y.z`).
4.  **Tag**: Create a git tag matching the version (e.g., `git tag v0.1.0`).
5.  **Push**: Push the commit and the tag (`git push origin main --tags`).