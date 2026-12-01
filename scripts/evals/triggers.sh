#!/usr/bin/env bash
set -euo pipefail

# Runs the trigger tests: checks that each skill's description makes the agent
# pick it, and not a sibling, for the queries in skills/<skill>/evals/triggers.json.
#
# Usage:
#   scripts/evals/triggers.sh [--keep] [skill...]
#
# With no skill, runs all five. Each query runs EVAL_TRIGGER_RUNS times (3),
# in parallel, each in a fresh copy of the notes repo in scripts/evals/notes/
# (a profile, an index and two process notes, all made up), with this repo
# loaded as a plugin, so the five skills compete for every query. A run stops
# at its first tool call: the query triggered the skill if that call invokes
# it. A query passes when it triggers the skill in at least half its runs, or,
# for should_trigger false, in fewer than half.
#
# Results go to skills/<skill>-workspace/<timestamp>/triggers-result.json,
# gitignored. --keep keeps the temporary folders. EVAL_MODEL chooses the model,
# EVAL_TRIGGER_TIMEOUT (60 seconds) how long to wait for a first tool call.
#
# Each run uses a temporary HOME and config folder, so none of your settings,
# plugins or memory load, and it can't see a login stored in the macOS
# Keychain: set CLAUDE_CODE_OAUTH_TOKEN (create one with `claude setup-token`)
# or ANTHROPIC_API_KEY. Runs cost model usage, so CI only validates the files.

die() {
	echo "error: $*" >&2
	exit 1
}

repo="$(cd "$(dirname "$0")/../.." && pwd)"
evals_dir="$repo/scripts/evals"

keep=0
skills=()
while [ $# -gt 0 ]; do
	case "$1" in
	--keep) keep=1 ;;
	-h | --help)
		sed -n '/^# Usage:/,/^# With no skill/p' "$0" | sed 's/^# \{0,1\}//' | sed '$d' >&2
		exit 2
		;;
	*) skills+=("$1") ;;
	esac
	shift
done
if [ ${#skills[@]} -eq 0 ]; then
	for dir in "$repo"/skills/*/; do
		case "$dir" in
		*-workspace/) continue ;;
		esac
		skills+=("$(basename "$dir")")
	done
fi

for tool in claude git jq; do
	command -v "$tool" >/dev/null || die "$tool is needed"
done
if [ -z "${CLAUDE_CODE_OAUTH_TOKEN:-}" ] && [ -z "${ANTHROPIC_API_KEY:-}" ]; then
	die "set CLAUDE_CODE_OAUTH_TOKEN (run 'claude setup-token' once) or ANTHROPIC_API_KEY"
fi

tmp_root="$(mktemp -d "${TMPDIR:-/tmp}/job-search-triggers.XXXXXX")"
cleanup() {
	if [ "$keep" = 1 ]; then
		echo "kept the temporary folders in $tmp_root"
	else
		rm -rf "$tmp_root"
	fi
}
trap cleanup EXIT

cat >"$tmp_root/gitconfig" <<'EOF'
[user]
	name = Eval
	email = eval@example.com
[commit]
	gpgsign = false
[init]
	defaultBranch = main
EOF
export GIT_CONFIG_GLOBAL="$tmp_root/gitconfig" GIT_CONFIG_NOSYSTEM=1
# Each run is a fresh, standalone session: drop every Claude Code variable the
# calling shell carries but the token. Run from inside a session, those
# include CLAUDE_CODE_PLUGIN_DIRS, which loads plugins whatever the config
# folder says.
for var in $(compgen -e); do
	case "$var" in
	CLAUDE_CODE_OAUTH_TOKEN) ;;
	CLAUDE*) unset "$var" ;;
	esac
done

model_args=()
[ -n "${EVAL_MODEL:-}" ] && model_args=(--model "$EVAL_MODEL")

# first_tool <transcript>: prints the first tool call, as Skill(<skill>),
# Bash(<start of the command>) or the tool name, or nothing.
first_tool() {
	jq -Rrn '[inputs | fromjson? | select(.type == "assistant") | .message.content[]?
		| select(.type == "tool_use")
		| if .name == "Skill" then "Skill(\(.input.skill // ""))"
		elif .name == "Bash" then "Bash(\(.input.command // "" | split("\n")[0] | .[0:60]))"
		else .name end
	] | first // empty' "$1"
}

# api_error <transcript>: prints the error a session stopped on when the API
# refused it (a usage limit, an overload), and nothing otherwise.
api_error() {
	jq -Rr 'fromjson? | select(.type == "result" and .is_error == true and .api_error_status != null)
		| .result // "API error \(.api_error_status)"' "$1" 2>/dev/null | tail -n 1
}

# trigger_run <query> <tmp>: runs the query once in a fresh copy of the notes
# repo and prints its first tool call, "(no tool)", "(timeout)" or
# "(api error)".
trigger_run() {
	local query="$1" tmp="$2" transcript pid alive first waited=0
	mkdir -p "$tmp/home" "$tmp/config"
	cp -R "$evals_dir/notes" "$tmp/repo"
	git -C "$tmp/repo" init -q
	git -C "$tmp/repo" add profile.md processes
	git -C "$tmp/repo" commit -qm "Notes"
	transcript="$tmp/transcript.jsonl"
	(
		cd "$tmp/repo"
		HOME="$tmp/home" CLAUDE_CONFIG_DIR="$tmp/config" exec claude -p "$query" \
			--output-format stream-json --verbose \
			--allowedTools "Bash,Read,Edit,Write,Glob,Grep,Skill" \
			--disallowedTools "AskUserQuestion" \
			--plugin-dir "$repo" \
			${model_args[@]+"${model_args[@]}"}
	) >"$transcript" 2>"$tmp/stderr.log" </dev/null &
	pid=$!
	while :; do
		alive=0
		kill -0 "$pid" 2>/dev/null && alive=1
		first="$(first_tool "$transcript")"
		[ -n "$first" ] && break
		if [ "$alive" = 0 ]; then
			first="(no tool)"
			[ -z "$(api_error "$transcript")" ] || first="(api error)"
			break
		fi
		if [ "$waited" -ge "${EVAL_TRIGGER_TIMEOUT:-60}" ]; then
			first="(timeout)"
			break
		fi
		sleep 1
		waited=$((waited + 1))
	done
	# Stop before the agent acts on the query.
	kill "$pid" 2>/dev/null || true
	wait "$pid" 2>/dev/null || true
	echo "$first"
}

runs="${EVAL_TRIGGER_RUNS:-3}"
stamp="$(date +%Y%m%d-%H%M%S)"
total_failed=0
for skill in "${skills[@]}"; do
	triggers_file="$repo/skills/$skill/evals/triggers.json"
	[ -f "$triggers_file" ] || die "$skill has no evals/triggers.json"
	workspace="$repo/skills/$skill-workspace/$stamp"
	mkdir -p "$workspace"
	results="$workspace/triggers-result.jsonl"
	: >"$results"
	echo "== $skill"
	count="$(jq length "$triggers_file")"
	q=0
	while [ "$q" -lt "$count" ]; do
		query="$(jq -r --argjson q "$q" '.[$q].query' "$triggers_file")"
		should="$(jq -r --argjson q "$q" '.[$q].should_trigger' "$triggers_file")"
		r=0
		while [ "$r" -lt "$runs" ]; do
			tmp="$tmp_root/$skill-$q-$r"
			mkdir -p "$tmp"
			trigger_run "$query" "$tmp" >"$tmp/first" &
			r=$((r + 1))
		done
		wait
		if grep -qxF "(api error)" "$tmp_root/$skill-$q"-*/first; then
			die "a session stopped on an API error, so the results are void: $(api_error "$(grep -lxF "(api error)" "$tmp_root/$skill-$q"-*/first | head -n 1 | xargs dirname)/transcript.jsonl")"
		fi
		cat "$tmp_root/$skill-$q"-*/first |
			jq -Rsc --arg query "$query" --argjson should "$should" --arg skill "$skill" '
				split("\n") | map(select(length > 0)) as $first
				| ($first | map(select(. == "Skill(\($skill))" or endswith(":\($skill))"))) | length) as $hits
				| (if ($first | length) == 0 then 0 else $hits / ($first | length) end) as $rate
				| {query: $query, should_trigger: $should, triggers: $hits, runs: ($first | length),
					trigger_rate: $rate, pass: (if $should then $rate >= 0.5 else $rate < 0.5 end),
					first_tools: $first}' >>"$results"
		jq -r '"\(if .pass then "PASS" else "FAIL" end) \(.triggers)/\(.runs) expected=\(.should_trigger): \(.query)\n     first calls: \(.first_tools | join(", "))"' <<<"$(tail -n 1 "$results")"
		q=$((q + 1))
	done
	jq -s --arg skill "$skill" '{skill_name: $skill, results: ., summary: {total: length, passed: (map(select(.pass)) | length), failed: (map(select(.pass | not)) | length)}}' \
		"$results" >"$workspace/triggers-result.json"
	rm -f "$results"
	failed="$(jq .summary.failed "$workspace/triggers-result.json")"
	total_failed=$((total_failed + failed))
	jq -r '"\(.summary.passed)/\(.summary.total) trigger queries passed"' "$workspace/triggers-result.json"
	echo "details: $workspace/triggers-result.json"
done
[ "$total_failed" -eq 0 ]
