# Git Workflow — Agent Rules

Applies to all staging, committing, branching, and pushing. Complements `terraform-azure.md` — both apply when actions overlap.

## Staging

- `git status` before staging. Stage with `git add <paths>` — never blanket `git add .` unless every change belongs to the commit.
- `git diff --cached` before every commit. If the diff contains a secret (key, token, connection string, certificate) — stop, remove it, rotate it, add to `.gitignore`.
- Never stage: `.tfstate`, `.tfstate.backup`, `.terraform/`, `*.tfplan`, `override.tf`, `*_override.tf`, `.env`, `*.pem`, `*.key`, `credentials.json`, `crash.log`.
- Confirm `.gitignore` covers the above before the first commit in a new repo.

## Commit messages — Conventional Commits

Format: `<type>[(<scope>)][!]: <summary>`

| Type | Use for |
|---|---|
| `feat` | New capability, resource, module, or variable |
| `fix` | Bug fix, incorrect config |
| `refactor` | Restructure, no functional change |
| `docs` | README, comments, descriptions only |
| `chore` | Dependency/provider bumps, tooling config |
| `style` | `terraform fmt` / whitespace only |
| `test` | Tests only |
| `perf` | Performance, no behaviour change |

**Scope** = module folder or area touched: `feat(network-hub): add private endpoint support`, `fix(sql-database): correct failover group name`, `chore(deps): bump azurerm to ~> 4.14`. Omit scope only for truly cross-cutting changes.

**Summary:** imperative mood, lowercase after colon, no trailing period, ≤ 50 chars.

**Body** (non-trivial changes): wrap at 72 chars, explain *why*, call out interface changes by name.

**Breaking changes:** append `!` to type/scope, add `BREAKING CHANGE:` footer naming the module, old interface, and migration step.

```
feat!(network-hub): rename subnet_id to private_endpoint_subnet_id

BREAKING CHANGE: `subnet_id` removed from network-hub. Rename to
`private_endpoint_subnet_id` in all calling root configurations.
```

**One logical change per commit:** interface change + README together; `terraform fmt` in its own `style:` commit; provider bumps in their own `chore(deps):` commit.

## Branches

- Never commit to `main`, `master`, or any protected branch.
- Name: `<type>/<short-slug>` — `feat/network-hub-peering`, `fix/sql-geo-replication`, `chore/bump-azurerm-4-14`. Lowercase, hyphen-separated, ≤ 40 chars.
- One topic per branch; split cross-cutting changes into separate PRs.

## Push and PR

- Push with `-u`: `git push -u origin <branch>`.
- Never `--force`. `--force-with-lease` only on your own unpushed branch.
- PR title = commit summary (Conventional Commits). Description: what changed, `terraform plan` summary, any breaking changes.
- Rebase locally before opening a PR (`git rebase origin/main`). Never amend or rebase already-pushed commits — add a new one.

## Pre-commit checklist

- [ ] `git status` — no unintended files
- [ ] `git diff --cached` — no secrets, state, or plan files
- [ ] Conventional Commit format, imperative summary ≤ 50 chars
- [ ] Breaking change flagged with `!` and `BREAKING CHANGE:` footer
- [ ] Interface change includes README update in same commit
- [ ] `terraform fmt -recursive` and `terraform validate` clean
