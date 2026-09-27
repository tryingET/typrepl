---
summary: "Repo-local engineering-core recognition for typREPL."
read_when:
  - "You are selecting engineering guidance or validation evidence for typREPL work."
  - "You need to know whether this repo has a first-class engineering-core lane."
type: "reference"
---

# typREPL engineering guidance

## Upstream owner

Shared engineering lane and discipline guidance comes from `/home/tryinget/ai-society/core/engineering-core`.
This file records the repo-local selected subset for typREPL, a Typst/REPL snippet or documentation surface without a first-class engineering-core lane. The repo `AGENTS.md`, when present, remains the operating authority for repo-specific workflow, source-owner boundaries, and read order.

Machine-readable recognition lives in `policy/engineering-lane.json`.

Release pin: `v0.12.0` (`3fc8387274dddccbae3d7fab80954ad483c9b681`).

## Selected lane status

- No first-class engineering-core language lane is selected (`no_primary_manifest`).

```bash
# No lane command is selected for this repo status.
```

## Implementation stack note

- `typst-snippets`
- `docs`

## Selected disciplines

- `validation`
- `testing`
- `security-privacy`
- `documentation`
- `dependency-governance`
- `specification-and-dsls`
- `engineering-reasoning`

Catalog/list commands:

```bash
uv tool -n run --from 'git+https://github.com/tryingET/core_engineering-core.git@3fc8387274dddccbae3d7fab80954ad483c9b681' engineering-core catalog --pretty
uv tool -n run --from 'git+https://github.com/tryingET/core_engineering-core.git@3fc8387274dddccbae3d7fab80954ad483c9b681' engineering-core list-disciplines
uv tool -n run --from 'git+https://github.com/tryingET/core_engineering-core.git@3fc8387274dddccbae3d7fab80954ad483c9b681' engineering-core list-templates
```

## Repo-local emphasis

- Do not invent a supported language lane when engineering-core does not provide one.
- Prefer repo-local deterministic wrappers, scripts, and documented validation commands over ad-hoc commands.
- Treat this file as a selector and override note, not a replacement for `AGENTS.md` or runtime task/evidence authority.

## Validation evidence expectations

For engineering-core recognition metadata changes:

```bash
python -m json.tool policy/engineering-lane.json >/tmp/typREPL-engineering-lane.json
node /home/tryinget/ai-society/core/agent-scripts/scripts/docs-list.mjs --docs . --strict
```

For code/runtime changes, follow the repo-local operating contract and run the smallest truthful validation command for the touched surface.

## Repo loop validation

This repo adopts `repo-loop-validation-v1` as an evidence-producing command surface for agent/orchestration loops. Engineering-core has no first-class implementation lane selected for this repo status; the loop commands map to repo-owned local validation and documentation checks.

Loop commands do not replace AK task scope, CI, release approval, downstream adoption approval, or production activation authority.

| Phase | Local command | Notes |
|---|---|---|
| `loop-doctor` | `just loop-doctor` | Non-failing diagnostic for tool versions, git state, AK binding, and obvious blockers. |
| `loop-verify-fast` | `just loop-verify-fast` | Runs policy JSON, local validation, and docs strict. |
| `loop-impact-plan` | `just loop-impact-plan` | Reports changed-file impact and the next bounded/wide check. |
| `loop-impact-run` | `just loop-impact-run` | Runs the bounded validation selected by the plan. |
| `loop-impact-wide` | `just loop-impact-wide` | Runs the wide local gate when wide validation is accepted. |
| `loop-landing-check` | `just loop-landing-check` | Runs the repo-declared landing gate before handoff/commit finalization. |

Local installation and Typst rendering behavior remain separately scoped; loop success does not certify installed-user environments.
