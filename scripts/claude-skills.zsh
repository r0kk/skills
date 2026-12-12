# Load this repo's skills into every local `claude` session.
#
# Source from ~/.zshrc:
#   source ~/gitpersonal/skills/scripts/claude-skills.zsh
#
# The repo is passed to Claude Code as a session plugin (--plugin-dir), so skills
# are read live from the working tree: edits apply on the next launch, nothing is
# copied into ~/.claude. Skills appear as `skills:<name>`.
# Bypass for one run with: command claude ...

# Repo root = parent of this file's folder. Override by exporting CLAUDE_SKILLS_REPO first.
: "${CLAUDE_SKILLS_REPO:=${${(%):-%x}:A:h:h}}"

claude() {
  if [[ -f "$CLAUDE_SKILLS_REPO/.claude-plugin/plugin.json" ]]; then
    command claude --plugin-dir "$CLAUDE_SKILLS_REPO" "$@"
  else
    command claude "$@"
  fi
}
