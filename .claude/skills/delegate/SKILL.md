---
name: delegate
description: Split the current task across scout, mechanic and worker agents following my delegation rules.
disable-model-invocation: true
---

# Delegate this

Split the task on the table following the delegation rules in my global CLAUDE.md.

1. Say which parts stay in the main session (design, prompts, security, money, anything I must approve, connector work) and which go to scout, mechanic or worker. Pick the cheapest agent that can do each part well.
2. Show me the split in a few lines before launching if any agent will edit files.
3. Write each brief with all five parts: goal and why, files to read and files it may change, what it must not do, the checks and what passing looks like, what to report and a word limit.
4. Run agents in parallel only on separate files, each editing agent in its own worktree.
5. When they return, review every diff yourself, rerun the checks, and report what you verified. Agents never commit, push, merge or deploy.
