---
name: job-apply
description: Prepare a job application with the user, end to end. Works through the application form, asks which CV they'll send and reviews it against the posting and their profile (proposing only the changes worth making), drafts the form answers and cover letter in the user's own voice, and asks one question at a time when the profile lacks something an answer needs. Records the final answers and CV version in the process note, and marks the process as applied once the user has sent it. Also reviews a CV on its own, against the profile, when there's no posting, for typos, wording and consistency. Use when the user is about to apply, asks for help with application questions, a cover letter or "why do you want to join", asks whether a CV is good for a role, or wants a CV reviewed or proofread. When the user only reports that they applied or sent an application, use job-tracker.
---

# Job apply

Help the user send an application they're proud of: a CV that fits the role, and answers that sound like them and are true. You draft and check; the user decides and sends.

## 1. Find the context

- **The process note** for this company and role, in the process-notes folder the profile records. It usually holds the posting, the fit analysis and the form's questions already. If there's no note, offer to run `job-scout` first; if the user only wants help with the application, create the note from the `job-scout` skill's [process note template](../job-scout/references/process-note-template.md) (if `job-scout` isn't installed, follow an existing process note) and add it to the index.
- **The professional profile**, in full: the career record, expectations (salary, notice period, contract, right to work), ready-to-use CV texts, wording notes, a checklist before sending a CV, and the settled points. Never reopen a settled point.
- **How notes are written:** the profile's *Note conventions* (links, private comments, callouts, frontmatter and tags, language). If it records none, work them out as the `professional-profile` skill's [note conventions](../professional-profile/references/note-conventions.md) describe, and add them to the profile; if that skill isn't installed, follow the repo's `CLAUDE.md` or `AGENTS.md` and its existing notes.
- **Earlier applications:** the other process notes' *Application* sections. Reuse answers the user already wrote and liked (adapted, not copied blindly), and see which CV versions went where.
- **Stories:** if the repo keeps interview stories (a prep note, a stories section), read them. They're the raw material for the "tell us about a time" questions.

## 2. Get the form

Use the questions already in the process note. If they aren't there, get them from the job board (see the `job-scout` skill's [job boards](../job-scout/references/job-boards.md): Workable and Greenhouse expose the form; Ashby doesn't. If that skill isn't installed, try the page) or ask the user to paste them. List every field, mark the required ones, and save the list in the note's *Application* section.

## 3. The CV

Ask which CV the user plans to send: a file (PDF or document) or a version name from an earlier application. Read it in full. If it's a Google Doc or another link you can't open, ask for a PDF export.

Review it against three things: the posting, the profile, and the profile's own CV rules (checklist, wording notes, settled points). See [CV checks](references/cv-checks.md) for what to look for. Then:

- Propose only changes that matter for **this** role or fix a real error: a missing skill the posting asks for and the user has, a stronger order of bullets, a wrong date, a typo. Number them, so the user can answer by number. Say plainly when the CV is already good for the role.
- Don't rewrite the CV in a different style, and don't add stories or anecdotes to it.
- The user edits the CV themselves and may send new versions. Review each new version against the previous one: what changed, what's still open. Stop when they're happy.

Record in the process note which CV version they'll send (its file or version name). A new fact or wording the user confirms during the review (a skill, a date, a better phrase) also goes into the profile, so the next CV starts from it.

## 4. Ask what's missing

When an answer needs something the profile doesn't have (a technology the posting names, a number for an achievement, whether they'd relocate, a start date), ask instead of guessing.

- One question per message, with a counter and your recommended answer, then wait:

  ```
  ❓ **Question 1 of 3 - <short title>**: <what the form or posting asks, and what's missing from the profile>

  ➡️ <your recommended answer, or "No guess" if there's nothing to base one on>
  ```

- Count the questions before the first one; update the total when an answer opens or settles others. Ask only what an answer needs. If nothing is missing, skip this step.
- Each answer is a fact about the user: add it to the profile and say so in one line.

## 5. Draft the answers

Draft every question the form asks, one by one, and the cover letter if the form takes one and the user wants it.

**Voice.** Write as the user, not as a recruiter would. Follow the writing style the profile records (tone, level of language, length). If it records none, keep the drafts plain and close to how the user writes to you, and once they've adjusted a draft or two, offer to record their style in the profile. The answers must sound like them in an interview. Use their own phrases from the profile and earlier answers. No buzzwords, no claims the profile doesn't support.

**Content.**

- **Why us / why this role:** the user's real reasons (from the profile and the process note's *Why I'm interested*), connected to something specific about this company. Ask if the reasons aren't recorded.
- **"Tell us about a time…":** pick a story that fits the question, from the stories or the profile. Don't use the same story twice in one application. If the user brings a new story, ask what you need to tell it well (the situation, what they did, the result with a number), draft it, and offer to save it with the other stories.
- **Experience and technologies:** levels that match the profile, honest about what's old or only used a little.
- **Salary:** follow the user's strategy in the profile (for example, a target rather than the minimum, and the whole package). Never write the minimum.
- **Notice period, start date, right to work, location:** from the profile.
- **Voluntary or legal questions** (diversity, US self-identification, data consent): explain what the question means and that it's voluntary when it is. The user answers.
- **Cover letter:** connect the user's experience to the posting's must-haves, in four to six short paragraphs. Leave the reasons for joining to the "why" answer when the form has one, so they don't repeat.

Show each draft and adjust it with the user. Save the drafts in the process note's *Application* section, marked as drafts, so nothing is lost.

## 6. After sending

When the user says they've sent it:

- In the process note, replace the drafts with what was actually sent (the user may have edited it; ask for the final text if it changed), with the date, and the CV version.
- Update the stage table (the application `done`, with the date and anything the confirmation email said), the frontmatter `status` to `Applied`, and the process's row in the index.

## CV review without a posting

When the user wants a CV reviewed with no application in mind, review it against the profile and its CV rules only: true and consistent facts, the checklist, the settled points, clarity. Then propose numbered changes, and iterate on new versions as in step 3. If the profile has a place for ready-to-use CV texts, offer to save the improved wording there.

## Rules

- Never submit a form, upload a file or contact anyone yourself. The user sends the application.
- Never invent experience, numbers or reasons. A gap stays a gap; say how to talk about it honestly instead.
- Keep confidential information about the user's current employer (reasons for leaving, internal figures, layoffs) out of everything that goes to the company.
- Don't commit unless the user asks.
