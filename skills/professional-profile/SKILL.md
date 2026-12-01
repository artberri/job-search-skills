---
name: professional-profile
description: Create or refresh the user's professional profile, one Markdown file with their whole career (roles, achievements, skills, open source, education) and what they want from their next job. Starts from a LinkedIn export, a CV PDF or any other source, then interviews the user one question at a time to fix gaps, contradictions and vague claims and to record their expectations. Safe to rerun on an old or outdated profile. Use when the user wants to write, build, update, refresh or review their professional profile, career record or "everything about my career" file, or gives a fact about their career or what they want next to record (a new title, a salary floor, a dealbreaker), before a job search, or when job-application, CV or interview work needs a profile that doesn't exist or is out of date.
---

# Professional profile

Build one Markdown file that holds the user's whole career and what they want next, so CVs, applications and interview prep can draw on it without asking the same things again. The file is the single source of truth: every fact the user confirms goes there.

The user decides what is true and what they want. Your job is to collect, organise, notice what's missing or inconsistent, and ask.

## 1. Find the profile

In this order:

1. **A path the user gave you.** Use it, even if the file doesn't exist yet.
2. **An existing profile in the repo.** Look for it before proposing anything: files named like `profile`, `professional profile`, `career`, `CV`, `resume` or `about me` (any case, any language, with or without emoji), and Markdown files whose content looks like a career record (an experience list with companies and dates). Check `README`, `CLAUDE.md`, `AGENTS.md` and any index or map notes, which often link to it. If you find one, confirm it with the user in one line and use it.
3. **Nothing found.** Study the repo's layout and conventions (folders, file naming, frontmatter, tags, link style, language, a career or job-search area if there is one), then propose a path and file name that fit, with a one-line reason, and ask. If the repo has no obvious place, propose a single file at a sensible top level.

Read the repo's own instructions (`CLAUDE.md`, `AGENTS.md`, a conventions note) and follow them for the file. Then work out how the repo writes its notes (links, private comments, callouts, frontmatter and tags, file names, language), as [note conventions](references/note-conventions.md) describes, and record it in the profile's *Profile notes*: every job-search skill writes its notes that way. In a refresh, keep conventions already recorded. The repo's conventions win over the templates in these skills.

**Public repo check.** If the repo is a git repo with a remote, check whether the remote the user pushes to is public. Find it with `git remote -v` (usually `origin`; ignore remotes whose push URL is disabled) and ask GitHub about that exact repo: `gh api repos/<owner>/<repo> --jq .visibility`. Don't use a bare `gh repo view`: in a fork or a repo with an `upstream` remote it may answer for the upstream repo instead. If you can't tell, ask. If it's public and the profile's *Profile notes* don't record that the user approved it:

1. Always warn first, before writing anything: anyone can read the file, including the current employer, and a profile with job expectations tells them the user is looking for a job.
2. Ask whether to go on in this repo or put the profile somewhere private.
3. If the user approves, record it in *Profile notes* with the date ("Public repo: approved on YYYY-MM-DD"), so later runs don't warn again.

Once approved, warn only about private details of the employer (internal metrics, unreleased plans, internal URLs, colleagues, anything confidential) before writing them.

**Where hiring processes go.** Other job-search skills keep one note per hiring process (company and role) and an index of all processes (name, stage, next step, outcome). Record both locations in the profile's *Profile notes*, so those skills know where to write:

- If the profile already records them, keep them.
- Otherwise, look for an existing folder of process notes and an index (a note listing processes with their status). If you find them, confirm in one line.
- If there are none, propose a folder for the process notes and a path for the index that fit the repo's layout, usually next to the profile, and ask. Don't create them: the first process note creates them.

## 2. Choose the mode

- **New:** no profile yet. Create it from [the template](references/profile-template.md).
- **Refresh:** the profile exists. Read it in full first. Keep its structure and wording, and add missing sections from the template only where they help. Note:
  - when it was last reviewed (a "Last reviewed" line, the dates of its sources, or `git log -1 -- <file>` if it's tracked);
  - what's likely stale: the current role's end date and duration, "years of experience" figures, "now" or "current" wording, skills and versions, expectations;
  - the settled points recorded in it (see the template's *Profile notes*): never reopen those unless a new source contradicts them.

## 3. Collect sources

Read the profile's **Sources** section first. Don't ask again for a source already recorded there. In refresh mode, ask only whether there's anything newer than the recorded dates.

When sources are missing, ask for them in one message, listing what helps most:

- **LinkedIn:** the PDF export (on the profile page, *More → Save to PDF*) or a copy of the page text. LinkedIn pages need a login, so don't try to fetch them.
- **CV:** a PDF or document. Read PDFs with the Read tool, a few pages at a time if they're long.
- **Public pages you can fetch yourself:** a personal website, GitHub or GitLab profile, a portfolio, conference talk pages, blog.
- **Anything else:** performance reviews, feedback, a brag document, old job applications, notes already in the repo. In a repo that already holds career notes (reviews, impact logs, application notes), offer to read those too.

If the user has no source at hand, start from an empty profile and let the interview fill it.

Record every source you used in the profile's **Sources** section: what it is, where it is (URL or file name, not a path under the user's home folder), and the date it was read or exported. This is what stops the next run from asking again.

## 4. Draft from the sources

Read every source before writing. Then fill or update the profile:

- Merge the sources into one timeline. Where they disagree (dates, titles, years of experience, skills), don't pick one: list it as a question for the interview, and also under *Inconsistencies to fix* if one of the public sources is wrong (for example LinkedIn says 15 years, the CV says 20).
- Look up facts you can check yourself instead of asking: repository stars and descriptions, what a past company does and roughly how big it was, talk titles and years. Use a sub-agent for anything that needs several fetches, and keep going with the rest meanwhile.
- Write facts plainly. Don't add achievements, numbers, seniority or skills the sources don't support. Mark anything you inferred with a `to confirm` private comment, in the repo's syntax (`<!-- to confirm -->` in plain Markdown, `%% to confirm %%` in Obsidian), so the interview can settle it.
- Keep the user's own wording when a source has it, and write plainly.

Write this draft to the file before the interview, so nothing is lost if the session ends early, and tell the user it's a draft.

## 5. Interview the user

Read [the interview method](references/interview.md) and follow it. In short: map what's still open as a tree, ask one question at a time with a counter ("Question 3 of 12") and your recommended answer, at most 20 per round, wait for the answer, write it to the file, then pick the next question. Facts you can look up are your job; what's true about the user's career and what they want are theirs.

Cover three areas, in this order of priority:

**A. The record: make the current data true, complete and specific.**

- Contradictions between sources, and everything marked to confirm.
- Gaps: missing roles or dates, unexplained gaps between jobs, a role with no description.
- For each recent role (about the last ten years): what the company does and its size, the stack, the user's scope, and the two or three achievements they're proudest of, with a number or a concrete result where there is one (users, time saved, error rate, team size).
- Leadership, precisely: people management (line management, hiring, salary reviews), technical leadership (tech lead, architect) and informal mentoring are different things. Ask which applied where. Record whether a title such as "Tech Lead" or "Lead" was a management role or an individual-contributor role.
- Skills: which they use now, which are old, which they'd rather not do again.
- Side work: open source, talks, teaching, writing, communities. Which are still active.
- Languages, education, certifications, work permits and nationality (it answers visa questions).

**B. Expectations: what the user wants from the next job.** Record these in the profile even if the user isn't looking right now; mark them with the date they were given.

- Why they would move, or why they're looking, and whether they're actively looking.
- Role type: individual contributor, tech lead, manager, or a mix, and how much hands-on work they need.
- Company: size, stage, domain, product types they like or avoid.
- Ways of working they want or can't stand (remote or office, async, pair programming, on-call, pace, travel, team size).
- Location and contract: where they can work from, remote or hybrid, employee or contractor, employer of record.
- Money: current salary, target, minimum, and how they want to handle the salary question. Ask, don't assume they'll share it.
- Notice period and earliest start date.
- Dealbreakers and strong wishes.

**C. Writing style**, for anything other skills will write in the user's name (application answers, cover letters, CV text, messages, interview answers): the language they apply in, how formal, how long, and anything to avoid (for example idioms, if they're not writing in their first language). One or two questions are usually enough; record it in *Profile notes*.

Ask about B after the main gaps in A are settled, because answers about the record often shape what the user wants next.

The user may answer in another language, by voice, or in a long ramble. Pull out the facts, write them in the profile's language, and confirm anything you're unsure you understood, or that the answer leaves open ("I led the second migration" says nothing about the first).

## 6. Finish

- Update the file after each answer, or after a few short ones, not only at the end.
- Update *Profile notes*: the date of this review, settled points the user asked you not to raise again, and questions still open.
- Re-read the whole profile once: consistent dates and titles, past tense for past roles, no duplicated facts between sections, no leftover `to confirm` markers for points that were settled.
- Tell the user what changed, what's still open, and any inconsistencies in their public profiles (LinkedIn, website) worth fixing.
- Don't commit unless the user asks.

## Rules

- Never invent or inflate. A gap the user leaves open stays open, marked as a question.
- One place for each fact. If the repo has separate notes for a company or role, keep the detail there and link to it from the profile instead of copying it.
- Keep other people out of it beyond their role (a manager's name is fine if the user gives it; their personal life is not). Peer feedback quotes stay anonymous.
- From a current or past employer's internal sources, keep only the user's own work and the feedback about it: no internal business metrics, unreleased plans, internal URLs or confidential data. Figures the user gives you directly can be recorded as given.
