help:
    @just --list

doctor:
    @echo "repo: typREPL"
    @git --version
    @python3 --version
    @typst --version || true
    @fzf --version || true
    @ak repo show .

check:
    python3 -m json.tool policy/engineering-lane.json >/tmp/typREPL-engineering-lane.json
    bash -n bin/typrepl bin/typst-compile bin/typst-convert bin/typst-new bin/typst-tui install.sh uninstall.sh
    node /home/tryinget/ai-society/core/agent-scripts/scripts/docs-list.mjs --docs . --strict

test:
    bash -n bin/typrepl bin/typst-compile bin/typst-convert bin/typst-new bin/typst-tui install.sh uninstall.sh

lint:
    node /home/tryinget/ai-society/core/agent-scripts/scripts/docs-list.mjs --docs . --strict

fmt:
    @echo "no repo-wide formatter configured; preserve current project-local style unless explicitly in scope"

ci:
    python3 -m json.tool policy/engineering-lane.json >/tmp/typREPL-engineering-lane.json
    bash -n bin/typrepl bin/typst-compile bin/typst-convert bin/typst-new bin/typst-tui install.sh uninstall.sh
    node /home/tryinget/ai-society/core/agent-scripts/scripts/docs-list.mjs --docs . --strict

loop-doctor:
    @echo "phase=loop-doctor result=diagnostic scope=repo:typREPL"
    @echo "tooling:"
    @git --version || true
    @python3 --version || true
    @just --version || true
    @echo "git-status:"
    @git status --short || true
    @echo "ak-binding:"
    @ak repo show . || true
    @echo "authority-boundary: diagnostic only; AK/CI/release/local-install authority is unchanged"

loop-verify-fast:
    just check

loop-impact-plan:
    @echo "phase=loop-impact-plan result=passed scope=changed-files"
    @echo "impact=bounded"
    @echo "changed-files:"
    @git status --short || true
    @echo "next=just loop-impact-run"
    @echo "wide-if=shell entrypoints, Typst snippets/templates, installer behavior, docs, or governance surfaces change"

loop-impact-run:
    just loop-verify-fast

loop-impact-wide:
    just ci

loop-landing-check:
    just ci
