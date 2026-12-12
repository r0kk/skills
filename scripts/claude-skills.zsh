# `claudemy`: run Claude Code with this repo's skills loaded. Plain `claude` is untouched.
#
# Source from ~/.zshrc:
#   source ~/gitpersonal/skills/scripts/claude-skills.zsh
#
# The repo is passed to Claude Code as a session plugin (--plugin-dir), so skills
# are read live from the working tree: edits apply on the next launch, nothing is
# copied into ~/.claude. Skills appear as `skills:<name>`.
# All arguments are passed through, e.g. `claudemy -c` or `claudemy -p "..."`.

# Repo root = parent of this file's folder. Override by exporting CLAUDE_SKILLS_REPO first.
: "${CLAUDE_SKILLS_REPO:=${${(%):-%x}:A:h:h}}"

claudemy() {
  command claude --plugin-dir "$CLAUDE_SKILLS_REPO" "$@"
}
