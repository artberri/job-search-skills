#!/usr/bin/env bash
set -euo pipefail

# Validates the skills, the plugin manifests and the listings against the
# rules in AGENTS.md. Prints one line per problem and exits non-zero if there
# are any.

repo="$(cd "$(dirname "$0")/.." && pwd)"
cd "$repo"

errors=0
fail() {
	echo "error: $*" >&2
	errors=$((errors + 1))
}

command -v jq >/dev/null || {
	echo "error: jq is needed" >&2
	exit 1
}

# Prints the value of a top-level frontmatter field.
frontmatter_field() {
	awk -v key="$2" '
		NR == 1 && $0 != "---" { exit }
		NR > 1 && $0 == "---" { exit }
		NR > 1 && index($0, key ":") == 1 {
			sub("^" key ":[ \t]*", "")
			print
			exit
		}
	' "$1"
}

# Prints the whole value of a top-level frontmatter field on one line: a ">"
# or "|" block with its lines joined by spaces, a quoted value without its
# quotes. Enough to measure a value, not a YAML parser.
frontmatter_text() {
	awk -v key="$2" '
		NR == 1 && $0 != "---" { exit }
		NR > 1 && $0 == "---" { exit }
		in_value && /^[ \t]*$/ { next }
		in_value && /^[ \t]/ {
			sub(/^[ \t]+/, "")
			text = text (text == "" ? "" : " ") $0
			next
		}
		in_value { exit }
		NR > 1 && index($0, key ":") == 1 {
			text = $0
			sub("^" key ":[ \t]*", "", text)
			if (text ~ /^[>|][-+]?[ \t]*$/) {
				block = 1
				text = ""
			}
			in_value = 1
		}
		END {
			if (!block && (text ~ /^".*"$/ || text ~ /^\047.*\047$/))
				text = substr(text, 2, length(text) - 2)
			printf "%s", text
		}
	' "$1"
}

# Prints each frontmatter line whose value is an unquoted one-line scalar
# containing ": " or " #". Claude Code and Codex accept these; strict YAML
# parsers, like Copilot CLI's, read the first as a nested mapping and the
# second as a comment. Lines inside a ">" or "|" block are skipped.
frontmatter_unsafe_lines() {
	awk '
		NR == 1 && $0 != "---" { exit }
		NR > 1 && $0 == "---" { exit }
		NR == 1 { next }
		{
			match($0, /^[ \t]*/)
			indent = RLENGTH
		}
		in_block && (indent > block_indent || $0 ~ /^[ \t]*$/) { next }
		{ in_block = 0 }
		match($0, /^[ \t]*[A-Za-z0-9_-]+:[ \t]+/) {
			value = substr($0, RLENGTH + 1)
			if (value ~ /^[>|]/) {
				in_block = 1
				block_indent = indent
				next
			}
			if (value ~ /^["\047\[{]/) next
			if (value ~ /: / || value ~ /:$/ || value ~ / #/) print NR ": " $0
		}
	' "$1"
}

# Prints the targets of the Markdown links in a file, outside code blocks and
# inline code, so templates and examples can show placeholder links. Skips
# URLs, anchors and <placeholder> targets.
relative_links() {
	awk '
		/^[ \t]*```/ { fenced = !fenced; next }
		fenced { next }
		{
			line = $0
			gsub(/`[^`]*`/, "", line)
			while (match(line, /\]\([^)]+\)/)) {
				target = substr(line, RSTART + 2, RLENGTH - 3)
				line = substr(line, RSTART + RLENGTH)
				if (target ~ /^(https?:|mailto:|#|<)/) continue
				sub(/#.*/, "", target)
				print target
			}
		}
	' "$1"
}

valid_name() {
	printf '%s\n' "$1" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$'
}

skill_names=""
for skill_dir in skills/*/; do
	skill_dir="${skill_dir%/}"
	name="$(basename "$skill_dir")"
	skill_md="$skill_dir/SKILL.md"

	# skill-creator's eval runs (gitignored), not skills.
	case "$name" in
	*-workspace) continue ;;
	esac

	if [ ! -f "$skill_md" ]; then
		fail "$skill_dir has no SKILL.md"
		continue
	fi
	skill_names="$skill_names
$name"

	valid_name "$name" || fail "$skill_dir: name must be lowercase letters, digits and hyphens"
	fm_name="$(frontmatter_field "$skill_md" name)"
	[ "$fm_name" = "$name" ] || fail "$skill_md: frontmatter name '$fm_name' does not match the folder '$name'"

	# The Agent Skills spec caps a description at 1024 characters, and every
	# installed skill's description is loaded into every session. Counts
	# characters, not bytes, by dropping UTF-8 continuation bytes.
	length="$(frontmatter_text "$skill_md" description | LC_ALL=C tr -d '\200-\277' | wc -c | tr -d ' ')"
	if [ "$length" -eq 0 ]; then
		fail "$skill_md: missing description"
	elif [ "$length" -gt 1024 ]; then
		fail "$skill_md: description is $length characters; the limit is 1024"
	fi

	unsafe="$(frontmatter_unsafe_lines "$skill_md")"
	if [ -n "$unsafe" ]; then
		fail "$skill_md: quote these values or fold them into a >- block; strict YAML parsers (Copilot CLI) reject ': ' and ' #' in an unquoted value:$(printf '\n%s' "$unsafe")"
	fi

	# Only Claude Code fills in CLAUDE_SKILL_DIR; elsewhere the command fails.
	if grep -rlE --include='*.md' '\$\{?CLAUDE_SKILL_DIR' "$skill_dir" >/dev/null; then
		fail "$skill_dir: use <skill-dir>, not CLAUDE_SKILL_DIR, which only Claude Code fills in"
	fi

	# Relative links, cross-skill references included, must point to a file.
	while IFS= read -r md; do
		while IFS= read -r target; do
			[ -e "$(dirname "$md")/$target" ] || fail "$md: link to '$target', which does not exist"
		done < <(relative_links "$md")
	done < <(find "$skill_dir" -name '*.md' -not -path '*-workspace/*')

	# Trigger queries, in skill-creator's format; scripts/evals/triggers.sh runs them.
	triggers="$skill_dir/evals/triggers.json"
	if [ ! -f "$triggers" ]; then
		fail "$skill_dir has no evals/triggers.json"
	elif ! jq -e '
		type == "array" and length > 0
		and all(.[]; (.query | type == "string" and length > 0) and (.should_trigger | type == "boolean"))
		and any(.[]; .should_trigger) and any(.[]; .should_trigger | not)
	' "$triggers" >/dev/null 2>&1; then
		fail "$triggers: needs {query, should_trigger} entries, at least one true and one false"
	fi

	if ! grep -qF -- "- **[$name](./$skill_dir/SKILL.md)**" README.md; then
		fail "README.md does not list $name; add '- **[$name](./$skill_dir/SKILL.md)**' to the Skills section"
	fi
done
skill_names="$(printf '%s\n' "$skill_names" | grep . | sort)"

# skills.sh arranges the repo's page by this file's groups.
skills_sh=skills.sh.json
if ! jq -e . "$skills_sh" >/dev/null 2>&1; then
	fail "$skills_sh is missing or not valid JSON"
elif [ "$(jq -r '.groupings // [] | .[].skills // [] | .[]' "$skills_sh" | sort)" != "$skill_names" ]; then
	fail "$skills_sh: its groupings must list each skill once, and nothing else:$(printf '\n%s' "$skill_names")"
fi

manifest=.claude-plugin/plugin.json
marketplace=.claude-plugin/marketplace.json
if ! jq -e . "$manifest" >/dev/null 2>&1; then
	fail "$manifest is missing or not valid JSON"
else
	plugin_name="$(jq -r '.name // ""' "$manifest")"
	[ "$plugin_name" = job-search ] || fail "$manifest: name must be 'job-search', as in artberri/claude-plugins"
	[ "$(jq -c .skills "$manifest")" = '["./skills/"]' ] || fail "$manifest: skills must be [\"./skills/\"]"

	# Codex and Copilot CLI add this repo as a marketplace that lists the
	# plugin at its root. Renaming the marketplace breaks existing installs.
	if ! jq -e . "$marketplace" >/dev/null 2>&1; then
		fail "$marketplace is missing or not valid JSON"
	else
		[ "$(jq -r '.name // ""' "$marketplace")" = artberri-job-search ] ||
			fail "$marketplace: name must stay 'artberri-job-search'; renaming it breaks existing installs"
		jq -e --arg name "$plugin_name" '.plugins | length == 1 and .[0].name == $name and .[0].source == "./"' "$marketplace" >/dev/null ||
			fail "$marketplace: list one plugin, named '$plugin_name' as in $manifest, with source \"./\""
	fi

	# Claude Code, Codex and Copilot CLI reinstall the plugin only when its
	# version changes. Compared with JOB_SEARCH_VERSION_BASE (CI sets it), or
	# origin/main.
	version="$(jq -r '.version // ""' "$manifest")"
	printf '%s\n' "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' ||
		fail "$manifest: version must be x.y.z, not '$version'"
	base="${JOB_SEARCH_VERSION_BASE:-origin/main}"
	if git rev-parse -q --verify "$base^{commit}" >/dev/null; then
		base_version="$(git show "$base:$manifest" 2>/dev/null | jq -r '.version // ""' 2>/dev/null || true)"
		if [ "$version" = "$base_version" ] && ! git diff --quiet "$base" -- .claude-plugin skills ':(exclude)skills/*/evals/**'; then
			fail "$manifest: what the plugin ships changed since $base, but version is still $version; bump it so installs update"
		fi
	fi
fi

# The repo is public: no absolute paths to someone's home folder.
home_paths="$(git ls-files -z | xargs -0 grep -nE '/(Users|home)/[A-Za-z0-9._-]+/' -- 2>/dev/null | grep -v '^scripts/check.sh:' || true)"
if [ -n "$home_paths" ]; then
	fail "absolute paths to a home folder; use relative paths or ~:$(printf '\n%s' "$home_paths")"
fi

if [ "$errors" -gt 0 ]; then
	echo "$errors problem(s) found" >&2
	exit 1
fi
echo "all checks ok"
