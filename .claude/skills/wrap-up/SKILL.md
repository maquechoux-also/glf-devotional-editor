---
name: wrap-up
description: End a working session - run checks, update docs, clean up worktrees, write HANDOFF.md and commit.
disable-model-invocation: true
---

# Wrap up the session

Work through these in order. Keep every message to me short.

1. **Summarise.** From `git status` and `git diff`, say what changed this session in a few lines.

2. **Run the checks.** Use the project's checks (from its CLAUDE.md or package scripts). Fix failures or report them. Never call red work done.

3. **Update docs only where behaviour changed**: README, `docs/`, and the project CLAUDE.md. CLAUDE.md holds lasting rules and facts, never session notes; remove lines that are no longer true. Do not copy into CLAUDE.md what auto memory already holds.

4. **Clean up worktrees.** Run `git worktree list`. For each worktree other than the main one, work out its branch, whether it is merged into the default branch, and whether it has uncommitted changes.
   - Merged and clean: remove without asking (`git worktree remove`, then `git branch -d`).
   - Dirty or unmerged: list them and ask me once, with one multiple-choice question, what to do. The default is to keep them.
   - Finish with `git worktree prune`.

5. **Write the handoff note.** If the project already has a handoff-style file that its CLAUDE.md points to, use that file and its format. Otherwise write `HANDOFF.md` at the repo root, replacing the old one (it is a snapshot, not a log), under 40 lines, with these headings:
   - Date and branch
   - State (one or two sentences: what works, what does not)
   - Done this session
   - Next steps (ordered, concrete)
   - Open questions and blockers
   - Gotchas (things the next session would otherwise trip on)
   - How to verify (the commands to run)

6. **Link it.** Once HANDOFF.md exists, make sure the project CLAUDE.md contains the line `@HANDOFF.md` on its own line, outside any code block, so the next session loads it. If there is no CLAUDE.md, create a minimal one holding that line and the project's check commands.

7. **Commit.** Follow the project CLAUDE.md if it says how to commit and push. Otherwise show me the file list and message in one multiple-choice question: Commit / Commit and push / Leave uncommitted. Never push without that answer or a project rule allowing it.

8. **End with three lines**: what was done, what is next, anything that needs my attention.
