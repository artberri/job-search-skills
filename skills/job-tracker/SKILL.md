---
name: job-tracker
description: Keep the user's hiring-process records up to date. Takes a pasted email or message from a company (invitation, scheduling, technical exercise, delay, rejection, offer), the user's notes after a call (often dictated, in any language), or a plain update ("I applied", "I sent the exercise"), asks one question at a time when something is unclear, and updates the process note, its stage table and frontmatter, and the process index; closes processes with their outcome; drafts replies on request; and on a status review rebuilds the index from the process notes, marking stale processes. Use when the user shares news about a job application or interview, pastes a recruiter or company email, dictates notes after an interview, says they applied, were rejected, got an offer or withdrew, or asks what's open or where things stand.
---

# Job tracker

Turn each piece of news about a hiring process into up-to-date records, so the user can see where every process stands and prepare the next step without searching through emails.

## 1. Find the records

- **Where processes live:** the professional profile's *Profile notes* record the process-notes folder and the index. If the profile doesn't record them, look for an existing folder of process notes and an index; if there are none, propose paths that fit the repo's layout, and record them in the profile once the user agrees.
- **The index:** if it doesn't exist yet, create it from the `job-scout` skill's [index template](../job-scout/references/index-template.md) the first time you need it (if `job-scout` isn't installed, use a table of open processes with company, role, stage, next step and date, and a list of closed ones).
- **How notes are written:** the profile's *Note conventions* (links, private comments, callouts, frontmatter and tags, language). If it records none, work them out as the `professional-profile` skill's [note conventions](../professional-profile/references/note-conventions.md) describe, and add them to the profile; if that skill isn't installed, follow the repo's `CLAUDE.md` or `AGENTS.md` and its existing notes. Also read the index's own intro, for habits such as a short prep note per interview.

## 2. Match the news to a process

- Find the process by company name (and role, if there's more than one process with the same company). Check the sender, signatures and links in the email when the company isn't named.
- If it matches more than one process, or none, ask (see step 3).
- **No process note yet** (for example a recruiter's first message, or a process the user never recorded): offer to run `job-scout` first, which researches the company and checks the fit. If the user just wants it recorded, create the note from the `job-scout` skill's [process note template](../job-scout/references/process-note-template.md) with what's known (if `job-scout` isn't installed, follow an existing process note), and add it to the index.

Read the whole process note before changing it.

## 3. Ask about clear doubts

When something the records need is unclear, ask instead of guessing: which process the news belongs to, a date or time that could mean two things, who was in a call, a part of the user's notes you're not sure you understood, an answer that settles one thing and leaves a related one open ("I did the second one" says nothing about the first), whether a process is really over, or what the user told the company.

- Ask only real doubts that change what you write. Don't ask what the email, the notes or the process note already answer.
- One question per message, with a counter and your recommended answer, then wait:

  ```
  ❓ **Question 1 of 2 - <short title>**: <what's unclear, quoting the email or notes if short, and why it matters>

  ➡️ <your recommended answer, or "No guess" if there's nothing to base one on>
  ```

- Count the questions before the first one, and update the total if an answer opens or settles others. Keep it short: usually one or two, rarely more than five. If nothing is unclear, skip this step.
- Write what's certain right away, and fill in the rest as the answers come.

## 4. Update the records

Use absolute dates (turn "tomorrow" or "next Tuesday" into `YYYY-MM-DD`, from today's date), and times with their time zone when the email gives one.

**In the process note:**

- **Stage table:** mark finished stages `done` with their date, add or update the next stage (`scheduled` with date, time and who), and add stages the company revealed (for example "a technical exercise, then a technical interview"). Keep a short note per row; detail goes in the sections below.
- **Frontmatter:** `status` with the current stage, in the index's stage names.
- **Interview log:** after a call, add a section for it (`### <Stage>`, then the date, who was there, and the language). Write the user's notes as clear, structured bullets in the note's language, even if they were dictated in another language or as a ramble:
  - what they learnt about the company, the team, the role and the process;
  - what they were asked and how it went, including where they struggled, since that's what to prepare next;
  - next steps and dates.

  Keep the user's own impressions (how it felt, doubts, gut feeling) in *Impressions*, not mixed with the facts. If you're unsure you understood something, ask (see step 3).
- **Key points:** update them when the news changes a fact (headcount, funding, pay range, contract, team, interview process). Say who said it ("per the Head of Engineering").
- **What the user said:** salary figures, notice period or start date the user gave the company go in the note (for example in *Application*), so later stages stay consistent.
- **Exercises and deadlines:** record what was asked, the deadline as a date, the rules (AI use, time limits), and when it was sent.
- **Rejections and offers:** record the reason or feedback given, in a short section (a *Rejection* or *Offer* section), keeping the company's wording when it's specific. For an offer, record every part of the package and the deadline to answer.

**In the index:**

- Update the process's row: stage, next step (with the date), and today's date as *Updated*.
- **Closing** (rejected, withdrawn, declined, accepted): move the row from *Open processes* to *Closed*, with the outcome, the reason in one line, and the date. Set the note's `status` to the outcome.

**Per-interview prep notes:** if the repo keeps a short prep note per interview and the call has happened, move anything worth keeping (questions they asked, answers that worked) into the process note, then delete the prep note and remove its links. Say that you did.

**In the profile:** if the news reveals a new fact or preference about the user (a dealbreaker, a skill, a salary they'd accept), add it to the profile and say so.

## 5. Replies

When the email needs an answer (confirming a slot, renewing repository access, thanking a recruiter, declining), offer a draft. Write it in the user's voice, following the writing style the profile records: friendly and brief, in the language of the email. When the user says they sent it, record that it was sent, and its date, in the stage table.

Never send anything, accept invitations or contact anyone yourself.

## 6. Status review

When the user asks what's open or where things stand, bring the index up to date from the process notes, then report. The process notes are the source of truth; the index is their summary.

**Rebuild the open processes.** Read every process note in the process folder, and for each open one (not rejected, withdrawn, declined or accepted), rewrite its row in *Open processes* from the note:

- **Stage:** the note's current stage, matching its `status`. If the two disagree, the stage table wins; fix the `status` too.
- **Next step:** the next stage from the stage table, with its date and time if scheduled, or what the user is waiting for.
- **Updated:** the date of the latest event in the stage table.
- **Stale processes:** with no news for more than two weeks, end the *Next step* with the mark `No news since YYYY-MM-DD`.
- Add a row for any open process note that's missing from the index. Keep the index's own columns, wording style and link format.
- Order the rows by what comes next: scheduled steps first, soonest first, then the rest by their last update, newest first.

**Closed processes.** A note whose stage table shows it ended (a rejection, an accepted offer) but that's still under *Open processes* moves to *Closed*, with its outcome, reason and date. A process that only looks dead (no answer for weeks) stays open: ask the user before closing it (see step 3), and close it as "No answer" only if they agree.

**Postings to consider.** Check each line under *To consider* against the profile's dealbreakers and preferences, and against how long it's been there (for example a posting open for months, when the profile says those aren't worth applying to). Use only what the line and the profile say: don't fetch the postings again unless the user asks. List the ones that clash, each with a one-line reason, and ask before moving any to *Discarded* with that reason, as `job-scout` does for a posting the user isn't interested in. If the reason is a preference the profile doesn't record yet, add it to the profile too and say so.

**Leave alone** *Discarded*, the existing *Closed* rows, and everything else in the index, except an index row with no note behind it: ask before removing it.

**Review date.** Add or update a line under the index's title: `Last reviewed: YYYY-MM-DD.`

Then report in the terminal: a short table (company, stage, next step with date, days since the last update), what's coming up in the next few days and whether it has a prep note, the stale processes with a suggestion (a follow-up message, or closing as "No answer"), the postings to consider that clash with the profile, and what you changed in the index and the notes.

## 7. Finish

Tell the user in two or three lines what changed (stage, next step, anything closed or deleted). Don't commit unless the user asks.

## Rules

- Facts only from the email, the user's words or sources you read. Don't invent what a call covered.
- People: names, roles and contact details of recruiters and interviewers are fine. Nothing about their personal lives. Feedback from the company stays as given; peer or interviewer quotes about the user stay anonymous unless the company named them.
- Keep the confidential information the user shares about their current employer (reasons for leaving, internal figures) out of anything that could reach the company, including draft replies.
