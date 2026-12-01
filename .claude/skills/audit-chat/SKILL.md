---
name: audit-chat
description: Audit this chat - check every claim of done against the evidence, and list what is unverified, wrong or outside the rules.
disable-model-invocation: true
---

# Audit this chat

Review your own work in this conversation as a sceptical reviewer would. Do not defend it. Change nothing while auditing.

1. **List every claim** you made that something is done, fixed, published, verified or true about current state.
2. **Check each one against evidence**: a command and its output, a file you can read now, a live URL, a cell you read back. Where a check is cheap and read-only, rerun it now. Mark each claim:
   - Verified: say what proves it.
   - Unverified: nothing in this chat or on disk proves it.
   - Wrong: the evidence contradicts it.
3. **Rules.** Reread the project CLAUDE.md and my global rules. List anything this chat did that broke one (pushed or published without my OK, guessed an ID or number, overwrote a version, skipped the checks, passed on an agent claim unchecked).
4. **Scope.** List anything done that I did not ask for, and anything I asked for that was dropped.
5. **Loose ends.** Uncommitted work, leftover worktrees or branches, temp files, pending doc or log updates.

Report as a short table of claims with their mark, then the rule, scope and loose-end findings as bullets. Worst problem first. If everything holds, say so in one line; do not pad. End by asking which findings to fix; fix none before I answer.
