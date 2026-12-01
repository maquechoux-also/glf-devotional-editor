---
name: land
description: Ship this work in one go - commit, pull request, checks, merge to main, clean up.
disable-model-invocation: true
---

# Land the work

One press means: save everything done here, get it onto the default branch, and leave the repo clean. Do it without asking, except at the stops below. Keep every message to me short.

1. **Defer to the project.** If the project has its own ship, deploy or publish command or skill (for example `.claude/commands/ship.md`), or its CLAUDE.md says how work lands, follow that instead, including any confirmation it requires. Say in one line that you are doing so.

2. **Look.** `git status --short`, the current branch, `git fetch origin`, and the full diff against the default branch, including commits not yet pushed. If there is nothing to land, say so and stop. If the folder has no remote, stop and tell me.

3. **Check for stops.** Read the whole diff. If it touches any of these, carry on up to the open pull request, then stop and ask me once, naming what you found:
   - secrets, credentials, `.env` files or environment variables;
   - CLAUDE.md files, settings, hooks, agent or skill definitions, or scripts other projects depend on;
   - database migrations or anything that changes production data;
   - auth, billing or payments;
   - a major dependency upgrade or a large refactor;
   - a merge that deploys or publishes (the project says `main` goes live).
   A secret in the diff is different: do not commit it at all. Stop and tell me.

4. **Run the checks.** Use the project's checks (its CLAUDE.md or package scripts). If any fail, stop and report the failing output. Never land red work.

5. **Docs only.** If every changed file is writing (handoff files, notes, audits, READMEs) and the project's rules send docs straight to the default branch, commit there, push, and skip to step 8.

6. **Branch, commit, pull request.** If on the default branch, create a branch named for the work first. If `origin`'s default branch has moved, merge it in; on a conflict, stop and tell me. Commit everything in this repo's message style, as separate commits where the changes are unrelated. Push and open the pull request with `gh pr create`; the description says what changed and what was checked.

7. **Merge.** If the repo has CI, wait for it (`gh pr checks --watch`, at most about ten minutes); if it fails or is still running, stop and tell me. When the pull request is mergeable and green: `gh pr merge --merge --delete-branch`, switch to the default branch, pull, and delete the local branch if it is still there.

8. **Report in three lines:** what landed (pull request link and commit), which checks ran and their result, and anything left behind (other branches, worktrees, uncommitted files).

Never force-push. Never rewrite pushed history. Never deploy or publish beyond the merge itself. Never merge someone else's pull request.

$ARGUMENTS
