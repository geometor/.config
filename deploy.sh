#!/usr/bin/env bash
# GEOMETOR Workspace Deployment & Setup Script
# Deploys workspace configuration and clones missing repositories.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "=== GEOMETOR Workspace Deployment ==="
echo "Workspace Root: $WORKSPACE_ROOT"

# 1. Setup workspace root links and configuration files
echo "Setting up workspace files..."

# Symlink GEMINI.md to GEMINI.src.md
ln -sf ".config/GEMINI.src.md" "$WORKSPACE_ROOT/GEMINI.md"

# Copy/sync root workspace definitions if not already matching
[ -f "$SCRIPT_DIR/pyproject.toml_" ] && cp -f "$SCRIPT_DIR/pyproject.toml_" "$WORKSPACE_ROOT/pyproject.toml"
[ -f "$SCRIPT_DIR/uv.lock" ] && cp -f "$SCRIPT_DIR/uv.lock" "$WORKSPACE_ROOT/uv.lock"
[ -f "$SCRIPT_DIR/AGENT_INSTRUCTIONS.md" ] && cp -f "$SCRIPT_DIR/AGENT_INSTRUCTIONS.md" "$WORKSPACE_ROOT/AGENT_INSTRUCTIONS.md"
[ -f "$SCRIPT_DIR/STANDARDS.md" ] && cp -f "$SCRIPT_DIR/STANDARDS.md" "$WORKSPACE_ROOT/STANDARDS.md"
[ -f "$SCRIPT_DIR/CONTRIBUTING.md" ] && cp -f "$SCRIPT_DIR/CONTRIBUTING.md" "$WORKSPACE_ROOT/CONTRIBUTING.md"
[ -f "$SCRIPT_DIR/.geminiignore" ] && cp -f "$SCRIPT_DIR/.geminiignore" "$WORKSPACE_ROOT/.geminiignore"

if [ -d "$SCRIPT_DIR/todos" ]; then
    mkdir -p "$WORKSPACE_ROOT/todos"
    cp -rf "$SCRIPT_DIR/todos/"* "$WORKSPACE_ROOT/todos/"
fi

# 2. Clone missing member repositories (if requested or missing)
REPOS=(
    # Instrumenta & Machina (Engine, Press, Formalisms, SEER & Portals)
    "model"
    "explorer"
    "press"
    "catalog"
    "codes"
    "elementarium"
    "seer"
    "seer_navigator"
    "seer_sessions"
    "geometor.com"
    "constructions"
    ".github"
    # Synthesis & Constructio (Constructive, Synthetic, Projective & Catalogs)
    "elements"
    "etc"
    "fundamentals"
    "wildberger"
    "levels"
    "polyhedra"
    "trees"
    "altshiller-court"
    "casey"
    "euler"
    "feuerbach"
    "lemoine"
    "mascheroni"
    "petersen"
    "steiner"
    "divine"
    "gibert"
    "heptadecagon"
    "huntley"
    "knott"
    "livio"
    "posamentier"
    # Fontes Geometrici (Classical, Medieval & Renaissance Treatises)
    "euclid"
    "apollonius"
    "archimedes"
    "heron"
    "menelaus"
    "nicomachus"
    "pappus"
    "ptolemy"
    "fibonacci"
    "cusa"
    "piero"
    "pacioli"
    "durer"
    "kepler"
    "pascal"
    "ceva"
    "byrne"
    # Bibliotheca Noetica (Philosophical, Epistemological & Axiomatic Foundations)
    "plato"
    "aristotle"
    "proclus"
    "aquinas"
    "hoenen"
    "staudt"
    "pasch"
    "hilbert"
    "klein"
    "poincare"
    "bertrand-russell"
    # Morphogenesis & Natura (Living Geometry, Dynamic Symmetry & Cosmogony)
    "phyllotaxis"
    "thompson"
    "hambidge"
    "walter-russell"
)

CLONE_ALL="${1:-}"

if [ "$CLONE_ALL" = "--clone-all" ] || [ "$CLONE_ALL" = "-c" ]; then
    echo "Checking and cloning missing member repositories..."
    for repo in "${REPOS[@]}"; do
        if [ ! -d "$WORKSPACE_ROOT/$repo" ]; then
            echo "Cloning $repo..."
            git clone "git@github.com:geometor/${repo}.git" "$WORKSPACE_ROOT/$repo" || \
            git clone "https://github.com/geometor/${repo}.git" "$WORKSPACE_ROOT/$repo"
        else
            echo "  $repo exists."
        fi
    done
fi

# 3. Synchronize workspace .agents symlinks if clerk is available
if command -v clerk >/dev/null 2>&1; then
    echo "Syncing workspace .agents symlinks..."
    clerk agents sync --scope workspaces
fi

# 4. Synchronize UV workspace if uv is available
if command -v uv >/dev/null 2>&1; then
    echo "Syncing UV workspace environment..."
    (cd "$WORKSPACE_ROOT" && uv sync)
fi

echo "=== Deployment Complete ==="
