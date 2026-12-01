<p align="center"><img src=".claude-plugin/icon.png" width="112" alt=""></p>

# Job Search Skills

Agent skills for Claude Code, Codex and GitHub Copilot CLI that help you run a job search from your own notes: know your career by heart, judge each opening on facts, apply with a CV and answers that sound like you, prepare every interview, and always know where each process stands.

I wrote them during my own job search, after doing the same things with an agent again and again: pasting a posting and asking "should I apply?", answering the same form questions, checking the same CV against a new role, preparing the same kinds of calls, and updating my notes after every email. Each skill does one of those jobs.

Everything lives in plain Markdown files in a repository you own: an Obsidian vault, a notes repo, any folder under git. Nothing goes to a job board or a tracker service. The skills adapt to the repo's conventions instead of imposing theirs: the first run works out how your notes are written (wikilinks or Markdown links, private comments, callouts, frontmatter and tags, language) and records it in your profile, and every skill writes its notes that way.

They draft, research and keep records. You decide and you send: no skill applies to a job, submits a form or contacts anyone.

> **Keep it private.** These files hold your salary, your reasons for leaving and your opinion of each company. If the repo is public, your current employer can read that you're looking. `professional-profile` checks whether the repo is public, warns you, and records your answer.

## Installation

Install all five together: they share templates and references (the process note and index templates live in `job-scout`, the note conventions in `professional-profile`). Each one falls back to something sensible when a sibling is missing, but works best with the set. Pick one route per agent, because the plugin and skills.sh in the same agent give you every skill twice.

<details>
<summary><strong>Claude Code</strong></summary>

```sh
claude plugin marketplace add artberri/claude-plugins
claude plugin install job-search@artberri
```

Update with `claude plugin update job-search@artberri`.

</details>

<details>
<summary><strong>Codex</strong></summary>

```sh
codex plugin marketplace add artberri/job-search-skills
codex plugin add job-search@artberri-job-search
```

To update, run `codex plugin add job-search@artberri-job-search` again.

</details>

<details>
<summary><strong>GitHub Copilot CLI</strong></summary>

```sh
copilot plugin marketplace add artberri/job-search-skills
copilot plugin install job-search@artberri-job-search
```

Update with `copilot plugin update job-search@artberri-job-search`.

</details>

<details>
<summary><strong>Other agents</strong> (Gemini CLI, Cursor, OpenCode...)</summary>

[skills.sh](https://www.skills.sh/) copies the skills into a project, or with `-g` into your home folder:

```sh
npx skills add artberri/job-search-skills
```

Update with `npx skills update`.

</details>

Then, from your notes repo, start with `/professional-profile`.

## How they fit together

1. [`professional-profile`](./skills/professional-profile/SKILL.md) builds the profile every other skill reads: your career, what you're looking for, your dealbreakers and your writing style.
2. [`job-scout`](./skills/job-scout/SKILL.md) evaluates a posting, or a recruiter's message, and tells you whether to apply.
3. [`job-apply`](./skills/job-apply/SKILL.md) prepares the application: the CV you'll send, the form answers and the cover letter.
4. [`interview-prep`](./skills/interview-prep/SKILL.md) writes a short note for each interview, and rehearses it with you.
5. [`job-tracker`](./skills/job-tracker/SKILL.md) turns every email and call into updated records, and tells you what's open.

Each one works without the others, as long as there's a profile to read.

You don't need to name the skills: ask the way you'd ask anyone, and the agent picks the right one. In Claude Code you can also call one directly, for example `/job-search:job-scout`. A search might go like this (the companies are made up):

- *"Set up my professional profile. Here's my CV, and my LinkedIn export is in `~/Downloads/Profile.pdf`."* `professional-profile` drafts the profile from both, then interviews you, one question at a time, about what they don't say: why you'd move, your salary floor, your dealbreakers.
- *"Is this one worth applying to? https://jobs.example.com/fernhill/senior-backend"* `job-scout` reads the posting and the application form, looks up the company, checks it against your profile, and gives a verdict. If you go ahead, it creates the process note and adds it to the index.
- *"Help me apply to Fernhill."* `job-apply` checks your CV against the role and drafts the form answers and a cover letter in your voice. You review them and send them yourself.
- *"Fernhill's recruiter wants a call on Thursday at 10:00."* `job-tracker` records the stage and the date in the process note and the index.
- *"Prepare me for Thursday's call with Fernhill."* `interview-prep` writes a short note for the call, with your pitch, the likely questions and what to ask them, and can run a mock interview.
- *"The call went well. They asked about on-call and I have a technical interview next week."* `job-tracker` logs what was said and the next step.
- *"Where am I with everything?"* `job-tracker` lists the open processes and what each one is waiting on.

## Why these skills exist

Each skill fixes something that kept going wrong when I did this with an agent and no skills.

### Every application starts from zero

Without a record of your career, the agent asks the same things in every session, or fills the gaps with guesses: a wrong date, a skill you never used, a title that was never yours.

**The fix** is one profile that holds everything, and that every skill reads. [`professional-profile`](./skills/professional-profile/SKILL.md) builds it from your LinkedIn export, a CV, your website or any other source, records where each fact came from, and interviews you about the gaps and contradictions. It also records what you want next: role, company, ways of working, contract, salary and dealbreakers. Run it again months later and it refreshes what's stale without asking again for what's settled.

### "Should I apply?" gets answered on impressions

A posting reads well, so you apply. Then the first call reveals it's contractors only, or the pay is below your floor, or the team pairs all day.

**The fix** is [`job-scout`](./skills/job-scout/SKILL.md). It gets the full posting and the application form through the job board's public API (job pages often load empty for an agent), researches the company (size, funding, how they'd employ you, Glassdoor and Crunchbase through search, since both block automated fetches), checks your dealbreakers first, and gives a verdict with the reasons. It works for a recruiter's message too. It writes nothing until you decide.

### The agent guesses what it doesn't know

The posting asks for something your profile doesn't cover, and the agent assumes. Or it asks you twenty things in one message.

**The fix** is one question at a time, with a counter ("Question 2 of 4") and a recommended answer you can accept with "yes", and only when the answer changes the result. Every skill asks the same way. Every answer about you goes into the profile, so the next session doesn't need to ask.

### Application text that doesn't sound like you

An agent writes polished, long answers. Then the interviewer asks you about them, and you don't sound like the person who wrote them.

**The fix** is a writing style recorded in the profile (language, tone, length, what to avoid) that every skill follows when it writes in your name. [`job-apply`](./skills/job-apply/SKILL.md) drafts the answers and the cover letter that way, reuses the answers you already liked, never tells the same story twice in one application, and records exactly what you sent.

### The CV gets reviewed without the role in mind

A CV review with no context produces generic advice, and the same points come back in every review.

**The fix** is to review the CV as part of the application: [`job-apply`](./skills/job-apply/SKILL.md) asks which version you'll send, checks it against the posting and your profile, and proposes only the changes that matter for that role. Points you've settled are recorded in the profile and never raised again. It can also review a CV on its own, against your profile.

### Interview prep gets lost in long notes

The notes for a company grow long. During the call, you can't find the answer you prepared.

**The fix** is a short note per interview. [`interview-prep`](./skills/interview-prep/SKILL.md) works out what the stage usually covers, adjusts it with what the company said, and writes only what you need for that call: what to expect, your answers with the point to land, the stories that fit, your weak spots and the questions to ask. It can run a mock interview, and show the note as a page in the browser for the call, with a clock, a bar to jump between sections, checkboxes and a notes box. After the call, the note is deleted.

### Where things stand lives in your inbox

Emails arrive, calls happen, and the overview falls behind.

**The fix** is [`job-tracker`](./skills/job-tracker/SKILL.md). Paste an email or dictate your notes after a call, in any language, and it updates the process note, the stage and the index, records rejections with their reasons, and moves finished processes to *Closed*. Ask "what's open?" and it rebuilds the index from the process notes, marks the processes with no news for two weeks, and tells you what's coming up.

## Skills

- **[professional-profile](./skills/professional-profile/SKILL.md)**: create or refresh your career record and what you want next, from your sources and an interview.
- **[job-scout](./skills/job-scout/SKILL.md)**: evaluate a posting or a recruiter's message, and give a verdict.
- **[job-apply](./skills/job-apply/SKILL.md)**: the CV review, form answers and cover letter for an application, or a CV review on its own.
- **[interview-prep](./skills/interview-prep/SKILL.md)**: a short prep note for one interview, and a mock interview.
- **[job-tracker](./skills/job-tracker/SKILL.md)**: keep the process notes and the index up to date, and review what's open.

## The files they keep

| File | Written by | What it holds |
| --- | --- | --- |
| Professional profile | `professional-profile`, and every skill that learns a fact about you | Career, expectations, writing style, sources, settled points, and where the other files live |
| One note per process (`Company - Role`) | `job-scout`, then `job-apply` and `job-tracker` | The posting, the research, the fit analysis, the application as sent, the stages, interview notes |
| Process index | `job-scout` and `job-tracker` | Open processes with their next step, postings to consider, closed processes with their outcome |
| One prep note per interview | `interview-prep`, deleted by `job-tracker` after the call | Only what that call needs |
| Shared interview preparation (optional) | `interview-prep` and `job-apply` | Your pitch, stories and questions to ask, reused across processes |

The templates for the process note, the index and the prep note are in [`job-scout/references`](./skills/job-scout/references) and [`interview-prep/references`](./skills/interview-prep/references). They're plain Markdown; [note conventions](./skills/professional-profile/references/note-conventions.md) says how each skill turns them into your repo's style.

## What works where

So far they've been used day to day in Claude Code, in an Obsidian vault. Plain Markdown repos are supported through the note conventions, but have had less use. They don't depend on anything specific to Claude Code beyond reading sibling skills' reference files, and they haven't been tried in Codex or Copilot CLI yet.

## License

[MIT](./LICENSE)
