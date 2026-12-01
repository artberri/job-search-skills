---
name: interview-prep
description: >-
  Prepare the user for one specific job interview. Takes the process and the interview (from the invitation email, the process note or the user's words), works out what that stage usually covers, and writes a short prep note with only what the user needs during the call: what to expect, a checklist, their pitch and answers to the likely questions in their own voice, the stories that fit, technical material for an exercise or live coding, and questions to ask. Asks one question at a time for facts or stories it needs, can run a mock interview, and shows the note as a page in the browser to keep on screen during the call. Use when the user has an interview coming up, asks what to prepare or what they'll be asked, pastes an interview invitation, wants to rehearse, or wants their prep note on screen (as HTML, in the browser) for the call.
---

# Interview prep

Write one short note per interview, with only what the user needs for that call, so they can keep it open beside the video call. The process note keeps the full history; the prep note is temporary and is deleted after the call (the `job-tracker` skill does that when it records the debrief).

When a prep note for this interview already exists, update it instead of starting over: check what changed (date, interviewers, agenda) and go from there. If the user only wants it on screen, go straight to [step 6](#6-show-it-for-the-call).

## 1. What it needs

Ask for what's missing, in one message, before doing anything else:

- **Which process and which interview:** company, stage (recruiter screen, manager, technical, team, final) and date. Often all of it is in the invitation email; ask the user to paste it if they haven't. A process with no note yet: offer `job-scout` first.
- **Time, length and format:** video or phone, language, whether there's live coding or a presentation.
- **Who:** names and roles of the interviewers, if known. Look up their public profiles (company page, blog, talks, GitHub) for their role and focus, never their personal life.
- **For a technical interview:** the take-home exercise (repo or files) and the brief, if there was one.

Then read, without asking:

- the **process note** in full: posting, fit analysis, why the user is interested, things to weigh, application answers and CV version, earlier interview notes (what was asked, where they struggled, what the company said about the next stages);
- the **professional profile:** career, expectations (salary strategy, notice period, contract), settled points;
- the **shared interview preparation** note, if the repo has one (pitch, stories, questions to ask, logistics checklist). The profile's *Profile notes* may record where it is; if not, look for it, and if there's none, offer to start one next to the process notes and record its path in the profile;
- **how notes are written:** the profile's *Note conventions* (links, private comments, callouts, frontmatter and tags, language). If it records none, work them out as the `professional-profile` skill's [note conventions](../professional-profile/references/note-conventions.md) describe, and add them to the profile; if that skill isn't installed, follow the repo's `CLAUDE.md` or `AGENTS.md` and its existing notes.
- **earlier prep notes or interview logs** from other processes, to reuse answers that worked.

## 2. Work out what the stage covers

Use [the stage guide](references/stages.md) as a starting point, then adjust it with what this company said (the invitation's agenda, the posting's process, Glassdoor interview reviews already in the process note) and with what happened in earlier stages of this process. If an earlier interviewer said what comes next, that wins.

## 3. Ask what you need

Some answers need facts or stories the notes don't have: a number for an achievement, how the user's current team ships a feature end to end, a story for "a time you disagreed", their reasons for this company.

- One question per message, with a counter and your recommended answer, then wait:

  ```
  ❓ **Question 1 of 4 - <short title>**: <what the interview will probably ask, and what's missing>

  ➡️ <your recommended answer, or "No guess" if there's nothing to base one on>
  ```

- Count the questions first, and update the total when an answer opens or settles others. Ask only what the prep note needs; skip this step if nothing is missing.
- The user may answer by voice, in another language, or in a long ramble. Pull out the facts and confirm what you're unsure of, or what the answer leaves open ("I passed the second round" says nothing about the first).
- New facts go into the profile. New stories go into the shared interview preparation note, so other processes can use them. Say so in one line.

## 4. Write the prep note

Create it from [the prep note template](references/prep-note-template.md), next to the process note, named `Company - <Stage> (YYYY-MM-DD)`, and link it from the process note's stage table and the index row's next step. If the repo already has prep notes, keep consistent with them.

What makes it useful during the call:

- **Short.** Only what this interview needs. Detail stays in the process note; link to it.
- **Answers in the user's voice,** following the writing style the profile records, as they'd say them out loud, with a rough length ("about 1.5 minutes"). Keep the key idea of each answer visible ("The point to land: …"), so the user can say it in their own words instead of reading.
- **Stories that fit**, chosen for this company and stage, each with the point to land. Don't reuse a story the user already told this company unless asked.
- **Their side:** questions to ask, picked for this stage and this interviewer, and the open points from *things to weigh* that this stage can answer.
- **Weak spots:** gaps from the fit analysis or the exercise, with an honest way to talk about each one, said before they're asked when that's better.
- **Logistics:** time in the user's time zone, length, link or format, what to have open.
- A section at the end for notes during the call.

Private comments for the user, in the repo's syntax (`<!-- … -->` in plain Markdown, `%% … %%` in Obsidian), mark things to say in their own words or to decide before the call.

## 5. Rehearse, if the user wants

Offer a mock interview. Ask the likely questions one at a time, as the interviewer would (in the interview's language), and wait for each answer. After each one, give brief feedback: what landed, what was missing, and a shorter way to say it if it ran long. Don't rewrite the user's answer into yours; help them say theirs better. Update the prep note with what improved.

## 6. Show it for the call

Offer this once the note is final: a page in the browser, made from the prep note, to keep beside the video call. It adds what an editor can't give during a call: a clock with the time left, a bar to jump between sections, the points to land highlighted, checkboxes for the checklist and the questions to ask, and a notes box.

The prep note stays the source. The page is a snapshot: after changing the note, render it again.

1. Copy [the call view template](references/call-view-template.html) to a fixed path, so a new render replaces the old one and keeps the ticks and notes saved in the browser:

   ```sh
   dir="${TMPDIR:-/tmp}"; dir="${dir%/}/interview-prep"
   mkdir -p "$dir"
   cp "<skill-dir>/references/call-view-template.html" "$dir/<company>-<stage>-<YYYY-MM-DD>.html"
   ```

2. Fill it from the note, following the rules in the template's top comment. The wording is the user's, rehearsed: render it, don't rewrite it. Done when no `{{` is left and every section of the note has its place in the page and in the bar.
3. Open it: `open` on macOS, `xdg-open` on Linux. If neither works, give the path.
4. Tell the user, briefly: the path; that notes typed in the page live only in that browser, so they copy them (there's a button) for the debrief; and, if they'll share their screen, to share a single window, because the page shows their private comments and weak spots.

## 7. After the call

The debrief belongs to `job-tracker`: the user pastes or dictates their notes, and it records them in the process note, updates the stage and the index, and deletes the prep note. If the user starts debriefing here, hand over to that skill.

## Rules

- Never invent experience, numbers or stories. A gap stays a gap; prepare an honest way to talk about it.
- Keep confidential information about the user's current employer (layoffs, internal figures, unreleased plans) out of the answers. If it's in the notes as the user's private reasons, keep it marked as "for me only".
- Interviewers: role, public work and focus only.
- Don't commit unless the user asks.
