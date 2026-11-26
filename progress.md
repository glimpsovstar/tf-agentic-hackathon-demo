# progress.md

## Goal / scope

Public demo repo for a 60-minute agentic Terraform hackathon: Copilot agent mode in VS Code writes a module and a matching tfpolicy 0.5.0 policy for any cloud, tested locally with `terraform test` and `tfpolicy test`. Plan: `docs/superpowers/plans/2026-11-26-hackathon-repos.md`.

## Done

- Trimmed the kit to the module and policy workflows (minimum for the hackathon). Build report: `docs/superpowers/plans/build-report-trim.md`.
- Rewrote the four workflow skills for hackathon mode (one design file, one approval, tests first, one validation pass).
- New `validate-env.sh` (gates: terraform >= 1.14, tfpolicy; Git Bash safe, no jq).
- `.mcp.json` with the native `terraform-mcp-server`; one simple dev container.
- `.github/workflows/hackathon-ci.yml` (terraform and tfpolicy matrix, optional HCP Terraform speculative plan).
- README and AGENTS.md rewritten for the hackathon.
- Worked example `examples/s3-secure-storage/` (built separately).
- Ported the `.mcp.json` move from `test/copilot-run`; committed `devcontainer-lock.json`; README trust-folder step; `.vscode/settings.json` auto-approves read-only terminal commands; sync script excludes a worktree `.git` file. Synced to the Windows repo.

## In progress

- David's live Copilot run (26 Nov 2026, devcontainer, branch `test/copilot-run`, azurerm storage account, Claude Sonnet 5.5): env check READY, MCP running, 3 questions, design approved, test writer 3 min, developer over 12 min with 18 variables and about 1,235 lines. Too slow and too big for the 20-minute step.

## Next

1. Finish the live run: `/tf-policy-plan`, `/tf-policy-implement`; record times per step.
2. Tighten hackathon mode if the run confirms it: cap module scope (for example at most 8 variables, one resource plus its direct children) in tf-module-plan and the module constitution section 0.
3. Check why the research-notes "Create File" failed in the plan step (path or folder).
4. Confirm `chat.tools.terminal.autoApprove` works in the installed VS Code and on attendee laptops (assumption, not yet tested).
5. Publish both repos (fresh history, never the import commit `013b874`) only when David says so.

## Key context

- Env check: `bash .foundations/scripts/bash/validate-env.sh --json` (exit 0 ok, 1 gate failed, 2 warnings).
- Layout per team: `specs/{name}/design.md`, `specs/{name}/policy-design.md`, `modules/{name}/`, `modules/{name}/policy/{policies,tests}`.
- tfpolicy 0.5.0 needs `policy { required_providers {...} }` and registry access for `validate`. Kit offers only `advisory` and `mandatory`.
- CI YAML check: `actionlint .github/workflows/hackathon-ci.yml`.
- No internal names or internal links: grep before every push.

## Corrections (read first)

- 2026-11-10: When removing em dashes, use a colon after a label or lead-in, not a comma.
