# Note conventions

The templates in these skills are written in plain Markdown. Before writing a note from one, write it the way this repo writes its notes. Work the conventions out once, record them in the profile's *Profile notes* under **Note conventions**, and read them from there afterwards.

## What to record

- **Links between notes:** wikilinks (`[[Note title]]`, `[[Note title|text]]`) or Markdown links (`[text](relative/path.md)`), and whether Markdown paths are relative to the note or to the repo root.
- **Private comments:** text for the user only, hidden when the note is rendered: `%% … %%` in Obsidian, `<!-- … -->` in plain Markdown.
- **Callouts:** whether the repo uses them (`> [!info] Title` in Obsidian, `> [!NOTE]` on GitHub) or plain blockquotes.
- **Frontmatter:** whether notes have it, how tags are written (a YAML list, a space-separated string, inline `#tags`), and the fields the repo already uses.
- **File names and language:** how notes are named (spaces, case, emoji, dates), and the language notes are written in.
- **Back-links:** for example a first line that links to the parent note or index.

## How to find them

1. The repo's own instructions (`CLAUDE.md`, `AGENTS.md`, a conventions note, the `README`) win over everything else.
2. The tool the notes are written for:
	- An `.obsidian/` folder means an Obsidian vault: wikilinks, unless `.obsidian/app.json` sets `"useMarkdownLinks": true`; `%% … %%` comments; `> [!info]` callouts.
	- Other tools (Foam, Dendron, Logseq, a static-site generator, a docs site) have their own habits; read their config when there is one.
3. Three to five existing notes, preferably near where the new note goes: link style, comments, frontmatter, headings, back-links.
4. Nothing to go on (an empty repo): plain Markdown, relative Markdown links, `<!-- … -->` comments, and frontmatter with `tags` as a YAML list only if the user wants tags.

Say what you found in one line and record it. When the repo's own instructions document the conventions, record where (file and section) and a one-line summary, not a copy, so the two can't drift apart. Ask only when the signals disagree.

## Converting a template

- `[Text](<path>)` links become the recorded link style, with the target's real title or path.
- `<!-- … -->` comments become the recorded private-comment syntax.
- A plain blockquote that starts with a bold line becomes a callout, if the repo uses them.
- `tags:` takes the recorded tag format and the repo's own tags for career notes; drop it if the repo doesn't tag notes.
- Keep the template's sections and their order: only the syntax changes.
