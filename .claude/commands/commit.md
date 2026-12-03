---
description: Group related changes into atomic commits with Conventional Commit messages
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git add:*), Bash(git commit:*), Bash(git reset:*)
---

Review all changes in the repository, group related changes into logical atomic commits, and commit each group separately.

1. **Inspect the workspace:** Run `git status` and `git diff` (and `git diff --cached` if anything is already staged) to examine all modified, added, and deleted files.
2. **Security check:** Scan for sensitive files (such as `.env`, credentials, private keys, or secrets). If any are untracked or modified, warn me and stop before staging them.
3. **Reset existing staging (if mixed):** If unrelated changes are already staged together in the index, run `git reset` to unstage them so they can be grouped cleanly.
4. **Cluster related changes:** Partition all changes into logical, atomic groups based on feature, bug fix, refactor, documentation, or dependency updates:
   - Keep tightly coupled changes together (e.g., a component change + its unit test + its styles belong in one commit).
   - Separate unrelated changes into distinct commits (e.g., a bug fix in `auth/` should be committed separately from a formatting update in `README.md`).
   - If a single file contains two completely unrelated edits, note it and stage it with its primary logical group (or use `git add -p` if appropriate).
5. **Stage and commit each group sequentially:** For each logical group:
   - Stage only the files belonging to that group using `git add <file1> <file2> ...`.
   - Draft a message following the **Conventional Commits** specification:
     - Format: `<type>(<optional-scope>): <imperative summary>` (under 72 characters).
     - Valid types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`.
     - Use the imperative mood (e.g., "add rate limiting" rather than "added rate limiting").
     - Add a concise bulleted body after a blank line if the *why* behind the change is not obvious from the subject.
   - Run `git commit` for that group before moving to the next group.
6. **Final summary:** Once all groups are committed, output a list of every commit hash and message created, along with `git status` to confirm a clean working tree.