# Working in this repo

This repo holds agent skills for running a job search from Markdown notes. They ship as the `job-search` plugin (Claude Code, Codex, GitHub Copilot CLI) and through [skills.sh](https://skills.sh/artberri/job-search-skills).

[CONTRIBUTING.md](./CONTRIBUTING.md) is the guide for people. The rules it summarises are here.

## Layout

```
.github/workflows/
	check.yml          runs the checks on every push and pull request
.claude-plugin/
	plugin.json        the job-search plugin
	marketplace.json   this repo as a marketplace, for Codex and Copilot CLI
skills/<skill>/      SKILL.md plus references/ it loads on demand, and evals/triggers.json
scripts/
	check.sh           the checks
	evals/triggers.sh  the trigger tests
	evals/notes/       the made-up notes repo they run in
skills.sh.json       groups the skills on the repo's skills.sh page
```

## The skills work in any Markdown repo

This is the main design rule. A user's notes can be an Obsidian vault, a plain notes repo, a docs folder: the skills must never assume one.

- Templates (`job-scout/references/`, `interview-prep/references/`, `professional-profile/references/profile-template.md`) are plain Markdown: `[text](<path>)` links, `<!-- … -->` private comments, plain blockquotes.
- `professional-profile` works out how the repo writes notes and records it in the profile's *Profile notes* as **Note conventions**, following [note conventions](./skills/professional-profile/references/note-conventions.md). Every other skill reads them from the profile and converts the templates. Tool-specific syntax (wikilinks, `%% %%`, callouts) appears only as an example of what to detect.
- The user's paths (profile, process notes, index, shared interview prep) are never hard-coded: they're found and recorded in the profile.

## Shared files between skills

Skills read siblings' references through relative paths (`../job-scout/references/process-note-template.md`, `../professional-profile/references/note-conventions.md`). The plugin always installs the whole set; skills.sh may not. So every cross-skill reference says what to do when the sibling isn't installed. Keep that when adding one.

## Skill rules

- The folder name is the skill name, and matches `name` in the frontmatter.
- `description` says what the skill does and when to use it. It's loaded into every session, so it's as long as triggering needs and no longer, and under 1024 characters. Near misses that belong to a sibling skill can name the sibling. Two descriptions never claim the same request: when `job-apply` and `job-tracker` both listed "says they applied", the wrong one started. Run the trigger tests after changing a description, and add a query for any request that went to the wrong skill.
- Frontmatter is strict YAML (Copilot CLI parses it strictly): quote or fold a value containing `: ` or ` #`.
- A command that runs a file in the skill's folder writes it as `<skill-dir>/…`, never `${CLAUDE_SKILL_DIR}`, which only Claude Code fills in.
- Keep `SKILL.md` short; long material goes in `references/`.
- Every skill is listed in the README's *Skills* section and in one group of `skills.sh.json`.
- Skills never send, submit or apply on the user's behalf, never invent experience, and keep people's personal lives out of the notes. Those rules are in each skill; keep them.

## The plugin

- The plugin's name, `job-search` (the repo is `job-search-skills`), has to match in `plugin.json`, the plugin entry in `marketplace.json` and [artberri/claude-plugins](https://github.com/artberri/claude-plugins).
- Two marketplaces list it. This repo's `marketplace.json`, named `artberri-job-search` so it can't clash with another publisher's, is for Codex and Copilot CLI (`job-search@artberri-job-search`). Claude Code installs `job-search@artberri` from `artberri/claude-plugins`. Renaming either marketplace breaks updates for existing installs.
- `version` decides when installs update. Bump it in the same push as any change to what ships (the manifest or `skills/`): patch for fixes and wording, minor for new skills or behaviour, major when something users rely on goes away.
- After changing the manifest, run `claude plugin validate .`.

## Checks

Run `scripts/check.sh` before committing. It checks each skill's frontmatter (name, description length, strict YAML), `CLAUDE_SKILL_DIR`, that relative links (cross-skill references included) point to a file, the README and `skills.sh.json` listings, the manifests, the version bump, and absolute home paths. CI runs it, plus ShellCheck and shfmt.

The version check compares with `origin/main` (or `JOB_SEARCH_VERSION_BASE`, which CI sets) through `git diff`, which skips untracked files: run `git add -N` on new files first. Changes under `skills/*/evals/` don't count.

## Trigger tests

Each skill's `evals/triggers.json` holds `{query, should_trigger}` pairs that test its description, about half of them near misses that belong to a sibling. `scripts/evals/triggers.sh [skill...]` runs each query three times in a copy of `scripts/evals/notes/`, with the whole plugin loaded so the five skills compete, and records which skill the first tool call starts. Run them after changing a description. They need `CLAUDE_CODE_OAUTH_TOKEN` (from `claude setup-token`) or `ANTHROPIC_API_KEY`, and cost model usage, so CI only validates the files. Results go to `skills/<skill>-workspace/`, gitignored.

To run a skill by hand from an agent session, isolate it the same way `triggers.sh` does: a temporary `HOME`, the token, and no inherited `CLAUDE*` variables (`env -i`). A plain `HOME=` override still loads the session's config and plugins.

## Style

- Tabs for indentation, JSON included, except YAML.
- Shell scripts: Bash that runs on macOS's `/bin/bash` 3.2 and on Linux (mind BSD and GNU differences), with `set -euo pipefail` and quoted variables, clean under ShellCheck and shfmt.
- This repo is public: no secrets, personal data, real companies from the author's own search, or absolute paths with a username. Examples use made-up companies.