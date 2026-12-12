# Agent Rules

Local library for sources: fetch, store with a metadata card ("fiche"), optionally summarise. See `README.md`.

- Global working rules: `~/.claude/CLAUDE.md`; not repeated here.
- Contributing and security reporting: `CONTRIBUTING.md`, `SECURITY.md`.
- Dependencies: ranges pinned to a major version in `pyproject.toml`.

## Profile

- profile: tool (Python package, public repo `vannifr/sourceshelf`)
- critical: fetch and storage code in `sourceshelf/`, `.github/workflows/`
- deploy: none (installed with `pip install .`)
- sensitivity: public; no secrets, no private sources in examples
- check: `sh scripts/verify.sh`
- kind: code
