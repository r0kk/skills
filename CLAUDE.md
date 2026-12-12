# CLAUDE.md

This repository is a collection of Agent Skills for Claude (Claude Code, Claude.ai, the API). Each skill is a folder of instructions and supporting files that Claude loads on demand.

## Layout

```
skills/<skill-name>/        One folder per skill (the source of truth)
  SKILL.md                  Required. YAML frontmatter + instructions
  references/               Optional. Detailed docs linked from SKILL.md, loaded only when needed
  assets/                   Optional. Templates, icons and other files used in output
  scripts/                  Optional. Executable helpers the skill calls
  agents/                   Optional. Per-platform metadata (e.g. openai.yaml)
scripts/                    Repo tooling (validate.sh)
.claude-plugin/             plugin.json (repo root is one plugin) + marketplace.json
```

## Skill conventions

- The folder name, the frontmatter `name`, and the `.skill` archive name must all match, in kebab-case.
- `SKILL.md` frontmatter needs exactly `name` and `description`. The description is what Claude uses to decide whether to load the skill: say what it does *and* when to use it, with concrete trigger situations.
- Keep `SKILL.md` lean (well under 500 lines). Move detail into `references/*.md` and link to it with a relative path, saying when to read it.
- Reference files link only from `SKILL.md`, not from each other, so Claude never has to chase chains.
- Write instructions in the imperative, explain the *why* behind rules, and avoid filler that Claude already knows.
- No secrets, personal data or machine-specific paths inside a skill.

## Workflow

- Edit skills only in `skills/<name>/`. Don't commit `.skill` archives; the folder is the source of truth.
- Validate after changes: `scripts/validate.sh` (all skills) or `scripts/validate.sh <name>`. It checks frontmatter, naming, size and that relative links resolve.
- The repo root is a single Claude Code plugin named `skills`; skills under `skills/` are auto-discovered and load as `skills:<name>`. Check manifests with `claude plugin validate .`. Locally it is loaded by the `claudemy` shell function in `~/.zshrc` (`claude --plugin-dir ~/gitpersonal/skills`).
- When adding a new skill, also add its path to the `skills` list in `.claude-plugin/marketplace.json` and a row to the table in `README.md`.
- To import an existing `.skill` archive: unzip it into `skills/` (the archive's top-level folder is the skill name), then run the check.
