# skills

Personal collection of [Agent Skills](https://docs.claude.com/en/docs/agents-and-tools/agent-skills/overview) for Claude.

## Skills

| Skill | Description |
| --- | --- |
| [write-practical-psychology](skills/write-practical-psychology/SKILL.md) | Plan, draft, revise and review practical psychology and self-development books, chapters and exercises. |

## Usage

**Claude Code (`claudemy` command, recommended)** — add to `~/.zshrc`:

```sh
claudemy() { command claude --plugin-dir "$HOME/gitpersonal/skills" "$@"; }
```

Then run `claudemy` instead of `claude` to start a session with `--plugin-dir <this repo>`; all arguments pass through. Skills are read live from the working tree and appear as `skills:<name>`. Plain `claude` stays unchanged.

**Claude Code (as a plugin marketplace)**

```
/plugin marketplace add <path-or-git-url-of-this-repo>
/plugin install skills@skills
```

**Claude Code (manual)** — copy or symlink a skill folder into `~/.claude/skills/` (personal) or `<project>/.claude/skills/` (project):

```sh
ln -s "$PWD/skills/write-practical-psychology" ~/.claude/skills/write-practical-psychology
```

**Claude.ai** — zip the skill folder and upload it under Settings → Capabilities → Skills:

```sh
cd skills && zip -r ../write-practical-psychology.skill write-practical-psychology
```

## Development

```sh
scripts/validate.sh          # validate all skills
scripts/validate.sh <name>   # validate one skill
```

See [CLAUDE.md](CLAUDE.md) for conventions.
