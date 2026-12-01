#!/bin/bash
# PreToolUse guard for the mechanic and worker subagents.
# Blocks git history/branch changes, PR/release creation, publishing and deploys.
# Wired through agent frontmatter only; the main session is not affected.

cmd=$(jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$cmd" ] && exit 0

S='[[:space:]]'
START="(^|[;&|(\`]|$S)"
CMDPOS="(^|[;&|(\`])$S*"
END="($S|\$|[;&|)])"
# git plus any global options, e.g. -C <dir>, -c k=v, --git-dir=x
GIT="${START}git($S+(-[Cc]$S+(\"[^\"]*\"|'[^']*'|[^[:space:]]+)|--?[a-zA-Z-]+(=[^[:space:]]+)?))*$S+"
RUNNER="((npx|bunx|pnpm$S+dlx|pnpm$S+exec|yarn$S+dlx)$S+)?"

block() {
  echo "Blocked by agent-git-guard: $1 is not allowed for subagents. Leave the change uncommitted and report back; the main session handles git, publishing and deploys." >&2
  exit 2
}

[[ $cmd =~ ${GIT}(commit|push|pull|merge|rebase|reset|stash|tag|cherry-pick|revert|am)$END ]] && block "git ${BASH_REMATCH[6]}"
[[ $cmd =~ ${GIT}branch($S+[^;\&|]*)?$S(-[a-zA-Z]*[dDmM][a-zA-Z]*|--delete|--force)$END ]] && block "git branch delete/rename/force"
[[ $cmd =~ ${GIT}worktree$S+(remove|prune)$END ]] && block "git worktree remove/prune"
[[ $cmd =~ ${GIT}checkout$S+([^;\&|]*$S)?-B$END ]] && block "git checkout -B"
[[ $cmd =~ ${START}gh$S+pr$S+(create|merge)$END ]] && block "gh pr create/merge"
[[ $cmd =~ ${START}gh$S+release$S+create$END ]] && block "gh release create"
[[ $cmd =~ ${START}(npm|pnpm|yarn)$S+([^;\&|]*$S)?publish$END ]] && block "package publish"
[[ $cmd =~ ${CMDPOS}${RUNNER}(vercel|netlify|fly|flyctl|wrangler|firebase|railway|supabase)$END ]] && block "deploy tool"

exit 0
