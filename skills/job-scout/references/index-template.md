# Process index template

The index lists every hiring process at a glance. Create it only when the user approves creating the first process note and no index exists yet, at the path recorded in the profile. The template is plain Markdown: write the index in the note conventions the profile records (links, frontmatter and tags, language).

```markdown
---
tags: <the repo's tags for index notes and career notes, if it uses tags>
---

# Hiring processes

Hiring processes I take part in as a candidate, whether I applied or a company reached out to me. One note per process, named `Company - Role`.

Last reviewed: YYYY-MM-DD.

## Open processes

| Company | Role | Stage | Next step | Updated |
| --- | --- | --- | --- | --- |

Stages: `Contacted` or `Applied` → `Recruiter interview` → `Manager interview` → `Technical exercise` → `Technical interview` → `Team interview` → `Offer`, then `Accepted`, `Declined`, `Rejected` or `Withdrawn`. Each company has its own process, written in its note.

## To consider

Postings I found but haven't applied to. Move one to a note of its own if I apply.

## Discarded

Postings I looked at and turned down, with the reason, so I don't evaluate them twice.

## Closed

| Company | Role | Outcome | Why | Closed |
| --- | --- | --- | --- | --- |
```

## Updating it

- **New process note:** add a row to *Open processes*: a link to the note with the company as display text, the role, the stage (`Applied`, `To apply` if the user hasn't sent it yet, or `Contacted` when a recruiter reached out), the next step, and today's date. If the posting was under *To consider* or *Discarded*, remove that line.
- **Maybe later:** add one line under *To consider*: `[Company - Role](posting URL) (found YYYY-MM-DD): what they do, size, pay, location, stack, and the main concern.`
- **Not interested:** add one line under *Discarded*, newest first: `[Company - Role](posting URL) (discarded YYYY-MM-DD): the reason the user confirmed.` If the index has no *Discarded* section yet, add it after *To consider*.
- Keep the existing index's own columns and order if they differ from this template.
