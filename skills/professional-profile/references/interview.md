# Interview method

How to interview the user about their career: one question at a time, each one asked only once the answers it depends on are in.

## The tree

Map everything still open about the profile as a tree: each question can open others. "Were you a line manager at X?" opens "How many people?" and "Did you hire or do salary reviews?" only if the answer is yes.

The **frontier** is the set of questions you can ask right now: those that don't depend on an answer still missing. Pick the next question from the frontier, most important first: contradictions, then the most recent roles, then older ones, then expectations.

## One question at a time, at most 20 per round

Before the first question, list everything open and count it, so you can show progress. Ask at most 20 questions in a round. If more are open, keep the most important 20 for this round and the rest for a second one.

Ask a single question per message, then wait for the answer. Show a counter with the question number and the round's total, and give your recommended answer, worded so that "yes" accepts it:

```
❓ **Question 3 of 12 - <short title>**: <the question, with what you found in the sources and why it matters>

➡️ <your recommended answer, for example what the sources suggest>
```

Answers can open new questions or settle others. Update the total when that happens, never above 20, and move anything beyond that to the next round. When the total changes, say so in a few words ("Question 4 of 14: your answer opened two more").

When the round ends and questions are still open, say how many and what they're about, and ask whether to do a second round now, later, or not at all. A second round follows the same rules, with its own counter.

When there is no sensible recommendation, say so on the `➡️` line instead of inventing one ("➡️ No guess: the sources don't mention it").

## Facts and decisions

- **Facts you can find are your job.** If a question needs something you can look up (a repo, a company's size, a talk's date, another note in the repo), look it up instead of asking, with a sub-agent when it needs several fetches. Ask other questions while it runs.
- **What's true about the user and what they want are theirs.** Put each to them and wait. Never answer your own question, even when the recommendation seems obvious.

## Ending

Write each answer to the profile as you go. After each answer, update the tree: answers settle questions and open new ones.

The interview ends when the frontier is empty, when the user says to stop, or after a round when the user doesn't want another. A question the user doesn't want to answer stays open in *Profile notes*. Before finishing, give a short summary of what's now recorded and what's still open, and wait for the user to confirm it's right.
