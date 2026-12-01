# Contributing to Job Search Skills

Help is welcome, whether you are an experienced developer or about to send your first pull request. Have a look at the [open issues](https://github.com/artberri/job-search-skills/issues), and please follow the [code of conduct](CODE_OF_CONDUCT.md).

For anything bigger than a small fix, a new skill included, open an issue first and say what you'd like to change, so we can agree on the shape before you spend time on it.

## Trying a change

There is nothing to build: the skills are Markdown, and the agents load them as they are.

In Claude Code, load your clone as a plugin for one session:

```sh
claude --plugin-dir /path/to/job-search-skills
```

If you also installed the published plugin, disable it while you work (`claude plugin disable job-search@artberri`), so the session runs your copy.

Try changes in a throwaway notes repo, never your real one, and point `HOME` at a temporary folder if the change touches anything outside the repo. A temporary `HOME` has no login, so set `CLAUDE_CODE_OAUTH_TOKEN` (from `claude setup-token`) or `ANTHROPIC_API_KEY`. If you start `claude` from inside another Claude Code session, also start from a clean environment, or it inherits that session's `CLAUDE*` variables and loads its config and plugins: `env -i PATH="$PATH" HOME="$tmp" CLAUDE_CODE_OAUTH_TOKEN="$token" claude --plugin-dir .`. Check both an Obsidian vault and a plain Markdown repo when the change touches how notes are written.

## Writing or changing a skill

[AGENTS.md](AGENTS.md) has the rules. In short: the skills must work in any Markdown repo, templates stay plain Markdown, cross-skill references say what to do when the sibling is missing, and descriptions stay short. Use Anthropic's skill-creator plugin when you create or rework a skill.

After changing `.claude-plugin/`, run `claude plugin validate .`.

## Checks

You need **git**, **jq**, **ShellCheck** and **shfmt**. Before committing, run:

```sh
scripts/check.sh
git ls-files -z "*.sh" | xargs -0 shellcheck -x
shfmt -d .
```

CI runs the same on every push and pull request. `scripts/check.sh` fails when what the plugin ships changed but the version didn't; it compares with `origin/main` through `git diff`, which skips untracked files, so run `git add -N` on new files first.

After changing a skill's `description`, run its trigger tests with `scripts/evals/triggers.sh <skill>` (or no skill for all five). They run `claude -p` in a throwaway notes repo, so they need `CLAUDE_CODE_OAUTH_TOKEN` (from `claude setup-token`) or `ANTHROPIC_API_KEY`, and they cost model usage. Add a query to the skill's `evals/triggers.json` for any request that picked the wrong skill.

## Commits and pull requests

- Small commits, one topic each, with [Conventional Commits](https://www.conventionalcommits.org) subjects: `feat: …`, `fix: …`, `docs: …`. The body says why.
- A pull request says what changed, why, and how you checked it.
- Bump the `version` in [`.claude-plugin/plugin.json`](.claude-plugin/plugin.json) with any change to what the plugin ships.
- Never commit your own profile, process notes or anything personal.

## License

The skills are under the [MIT license](LICENSE); by contributing you agree your work is licensed the same way.
