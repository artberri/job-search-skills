---
name: job-scout
description: Evaluate one or more job opportunities for the user before they apply or reply, whether they found a posting or a recruiter reached out. Gets the full posting and its application form (or reads the recruiter's message), researches the company (size, funding, pay, contract, reviews on Glassdoor and Crunchbase), maps the requirements against the user's professional profile, checks their dealbreakers, asks one question at a time about anything the profile doesn't cover, and gives a verdict (apply, consider or skip). Writes nothing about the posting until the user decides; then it creates a hiring-process note from its template and adds it to the process index, or adds the posting to the index's "to consider" or "discarded" list, so a posting seen before is recognised. Use when the user shares a job posting link, pastes a recruiter's message or email, says they're thinking of applying, asks whether a role fits them, or wants to compare several openings.
---

# Job scout

Help the user decide whether an opportunity is worth pursuing, with facts instead of impressions. It can start in two ways:

- **A posting the user found:** they share a link and are thinking of applying.
- **A recruiter reached out:** they paste a message or email (LinkedIn, email, a Notion or PDF brief), with or without a link to a posting, and want to know whether to reply or take the call.

The verdict is a recommendation; the decision is the user's.

## 1. Find the context

Before fetching anything, find in the repo:

- **The professional profile:** the file with the user's career and what they're looking for (expectations, dealbreakers, salary, contract, location). Look for it the way the `professional-profile` skill does: by name (`profile`, `career`, `CV`, `resume`, any language) or by content. If there is none, or it has no expectations section, say so: the verdict will be weaker. Offer to run `professional-profile` first, or go on and ask for the two or three facts you need (location, contract, salary floor).
- **Where hiring processes are tracked:** the profile records it (its *Profile notes* name the process-notes folder and the index). If it doesn't, look for an existing folder of process notes and an index; if there's none, propose a folder and an index path that fit the repo's layout. Once the user agrees, record both in the profile's *Profile notes*, so the next run doesn't ask.
- **Past contact with the company:** search the repo for the company name. A previous application, rejection or note changes the advice. If the same posting (same link, or same company and role) is under the index's *Discarded* list, the user already turned it down: before fetching anything, tell them when and why, and ask whether something has changed. Evaluate it again only if they say so.
- **How notes are written:** the profile's *Note conventions* (links, private comments, callouts, frontmatter and tags, language). If it records none, work them out as the `professional-profile` skill's [note conventions](../professional-profile/references/note-conventions.md) describe, and add them to the profile; if that skill isn't installed, follow the repo's `CLAUDE.md` or `AGENTS.md` and its existing notes.

## 2. Get the posting

Job pages often load their content with JavaScript, so a plain fetch comes back empty. Use the job board's public API first. See [job boards](references/job-boards.md) for Workable, Ashby, Greenhouse, Lever and others, including how to get the **application form questions**, which often reveal what the company really screens for.

From the posting, note: title, locations and countries allowed, remote policy, contract type, salary, published date (an old or "always open" posting is less likely to get a reply), team and stack, requirements, nice-to-haves, benefits, interview process, and the form questions.

If you can't get the content, ask the user to paste the text, or the form questions.

**When a recruiter reached out**, start from their message:

- Note who contacted the user (name, role, agency or in-house), when, and through which channel, plus anything already proposed (a call date, salary, next steps).
- An agency recruiter often hides the company's name. Look for clues (domain, funding, size, stack) and search for the posting on the company's own careers page. If you can't tell which company it is, say so, and make "Which company is it?" one of the questions to ask the recruiter.
- If there's no posting at all, work from the message, and list what's missing (pay, contract, location, team) as questions for the recruiter rather than for the user.
- Check how long ago the message arrived. A late reply is fine, but mention it in the verdict.

## 3. Research the company

Use a sub-agent for this when it needs several fetches, and keep reading the posting meanwhile. Look for:

- **What they do and for whom**, in one or two plain sentences.
- **Size, stage and money:** headcount, funding rounds (amount, date, investors), revenue or profitability if published. Is the last round recent?
- **Where they're based and how they'd employ the user:** a legal entity in the user's country, an employer of record (Deel, Oyster, Remote), or contractors only.
- **Culture and working hours:** their careers or handbook pages on async work, flexibility, pace, on-call, pairing, office visits. Quote the exact words when they're a warning sign ("not everyone succeeds here").
- **Reviews and data sites:**
  - **Glassdoor:** rating, interview reviews (what each stage looked like) and recurring complaints.
  - **Crunchbase:** funding rounds, investors, headcount range, founders.
  - Also useful: Dealroom, Wellfound, tech press for funding news, the company's own blog.

  Glassdoor and Crunchbase block automated fetches. Search for them instead (`<company> glassdoor reviews`, `<company> glassdoor interview`, `<company> crunchbase funding`), use what the search results show, and always give the user the direct links so they can check. Don't guess what a page says.
- **Third-party estimates** (headcount, revenue, valuation from data aggregators) disagree often. Label them as estimates, name the source, and give the range when sources disagree.

Record every source with the date you checked it.

## 4. Assess the fit

Read the profile in full (and linked notes about the current job, if they hold the detail). Then:

- **Dealbreakers first.** Check every dealbreaker and strong wish in the profile against the posting and the research: country and contract, salary range against the floor, pairing, on-call, office or travel, pace, role type. A clear dealbreaker leads the summary, not a footnote.
- **Fit table:** each requirement or nice-to-have, what the user can show for it (a concrete role, project or result from the profile), and the gap if there is one. Be honest about gaps; don't stretch experience to cover them.
- **Things to weigh:** open questions and concerns (pay not published, funding, posting age, role scope).
- **Strong angles:** anything that sets the user apart for this role (they use the product, a matching open-source project, a domain they know).
- **Use the profile's settled points**, and don't reopen them (for example a title the user already said isn't a step back).

## 5. Ask what the profile doesn't answer

Some things in the posting may matter for the verdict while the profile says nothing about them: a way of working (pair programming all day, on-call, office days, travel), a technology or domain the user has never mentioned, a level or title question, a contract or location detail. Don't guess these, and don't hide them in *things to weigh*: ask.

- Ask only what changes the verdict or the fit table. Skip anything the profile, its linked notes or the research already answer.
- One question per message, with a counter and your recommended answer, then wait:

  ```
  ❓ **Question 1 of 3 - <short title>**: <what the posting says, quoted if short, and why it matters for the verdict>

  ➡️ <your recommended answer, or "No guess" if there's nothing to base one on>
  ```

- Count the questions before the first one, and update the total if an answer opens or settles others. Keep it short: rarely more than five. If there are no gaps, skip this step.
- Each answer is a fact about the user, so it belongs in the profile, not only in this evaluation. Add it to the right place (for example a dealbreaker under the expectations, or a skill under the record) and tell the user in one line. This is the only thing the skill writes before the user decides about the posting.
- If an answer is a dealbreaker, you can stop the questions there and go straight to the report.

## 6. Report and stop

Give the user, in the terminal:

1. **The role** in two or three lines: company, title, location and contract, pay, when it was posted (or when the recruiter wrote, and who they are).
2. **Verdict:** apply, consider or skip (for a recruiter: take the call, reply with questions first, or decline), with the main reason in one sentence. Lead with any dealbreaker.
3. **Why it fits**, then **things to weigh**, as short bullets. Include the fit table only when it adds something beyond these bullets, or when the user asks.
4. **Sources** as links, including the Glassdoor and Crunchbase pages.

For several postings at once, start with a short comparison table (company, role, pay, location, verdict, main reason), then go into detail only for the ones worth it, or the ones the user picks.

Then ask what to do, and **write nothing until the user answers**:

- **Applying, or going ahead with the recruiter:** create the process note from [the process note template](references/process-note-template.md), filled with what you found, including the fit table, the sources and a full copy of the posting, not a summary (and of the recruiter's message, without their personal details beyond name, role and contact). For a recruiter, set the status to `Contacted`, the source to "Recruiter reached out", and `contacted` to the date of their message, and add the recruiter as the first row of the process table. Check one or two existing process notes so it stays consistent with them. Then update the index: add the row to the open processes, and remove the posting from *To consider* or *Discarded* if it was there. If there's no index yet, create it from [the index template](references/index-template.md).
- **Maybe later:** add one line to the index's *To consider* list, as described in [the index template](references/index-template.md).
- **Not interested:** propose the reason in one line, taken from the verdict (for example "Strong Go and production Kubernetes are both gaps"), and ask the user to confirm or correct it. Then add the posting to the index's *Discarded* list with that reason, as described in [the index template](references/index-template.md), and remove it from *To consider* if it was there. If the reason is a preference the profile doesn't record yet (for example "the posting has been open too long"), add it to the profile too and say so.

For a recruiter, offer to draft the reply too (taking the call, asking the missing questions, or declining politely), in the user's voice, following the writing style the profile records. The user sends it; you never do.

If the user corrects a fact about themselves later in the conversation ("my current title is an IC role"), it also belongs in the profile. Add it there and say so, so the next evaluation gets it right.

## Rules

- Never apply, sign up or contact anyone on the user's behalf.
- Facts only from sources you read. Mark estimates and guesses as such.
- Keep the user's private data out of anything sent outside (searches, forms).
- Don't commit unless the user asks.
