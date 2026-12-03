---
description: Stage all changes and create a Conventional Commit message
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*)
---

Review the current repository changes and create a clean, accurate Git commit.

1. Run `git status` and `git diff` (including `git diff --cached` if files are already staged) to inspect all modified, added, and deleted files.
2. Check for sensitive files (such as `.env`, credentials, or API keys). If any are untracked or modified, warn me and stop before staging them.
3. Group logically related changes. If the working tree contains unrelated changes that belong in separate commits, ask whether to split them or commit everything together.
4. Stage the appropriate files using `git add`.
5. Draft a commit message following the **Conventional Commits** specification:
   - Format: `<type>(<optional-scope>): <imperative summary>` (keep the subject line under 72 characters).
   - Valid types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`.
   - Use the imperative mood (e.g., "add validation" instead of "added validation").
   - If the change is complex, include a blank line followed by a concise bulleted body explaining *why* the change was made.
6. Execute `git commit` with the drafted message and display the resulting commit hash and summary.