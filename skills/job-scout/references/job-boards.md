# Getting postings from job boards

Most job boards render the posting with JavaScript, so fetching the page returns little or nothing. Their public APIs return the full text as JSON. Fetch them with `curl -s` and read the JSON with a short script (strip the HTML tags from descriptions). These endpoints change from time to time: if one stops working, fall back to the page, then to asking the user to paste the text.

## Workable

URL: `https://apply.workable.com/<account>/j/<shortcode>/`

- **Posting:** `https://apply.workable.com/api/v2/accounts/<account>/jobs/<shortcode>`. Fields: `title`, `locations`, `workplace`, `type`, `department`, `published`, and HTML in `description`, `requirements` and `benefits`.
- **Application form:** `https://apply.workable.com/api/v1/jobs/<shortcode>/form`. A list of sections, each with `fields` that have a `label`. The custom questions are usually in the "Details" section.

## Ashby

URL: `https://jobs.ashbyhq.com/<board>/<job-id>`, or a company careers page with `?ashby_jid=<job-id>`.

- **Postings:** `https://api.ashbyhq.com/posting-api/job-board/<board>?includeCompensation=true` lists all open jobs. Find the one whose `id` matches. Fields: `title`, `location`, `secondaryLocations`, `workplaceType`, `isRemote`, `employmentType`, `publishedAt`, `compensation`, `descriptionPlain`.
- **Application form:** not in the public API. Ask the user to paste the questions if they matter.
- When the job sits on the company's own careers page, the board name is usually the company name; check the page source for `ashbyhq.com/<board>`.

## Greenhouse

URL: `https://boards.greenhouse.io/<board>/jobs/<id>`, `https://job-boards.greenhouse.io/<board>/jobs/<id>`, or a company page with `?gh_jid=<id>`.

- **Posting and form:** `https://boards-api.greenhouse.io/v1/boards/<board>/jobs/<id>?questions=true`. Fields: `title`, `location`, `updated_at`, `content` (HTML-escaped), and `questions` with each `label` and whether it's `required`.
- **Board name on a company page:** look in the page source for `greenhouse.io/embed/job_board/js?for=<board>`.
- To list all jobs: `https://boards-api.greenhouse.io/v1/boards/<board>/jobs`.

## Lever

URL: `https://jobs.lever.co/<company>/<id>`

- **Posting:** `https://api.lever.co/v0/postings/<company>/<id>`. Fields: `text` (title), `categories` (location, team, commitment), `descriptionPlain`, `lists` (requirements and the like), `additionalPlain`, `workplaceType`, `salaryRange` when published.

## Others

- **Teamtailor** (`<company>.teamtailor.com/jobs/...`): the page is usually server-rendered, so a normal fetch works.
- **Notion** pages (`*.notion.site`): render with JavaScript and are hard to fetch. Ask the user to paste the text.
- **LinkedIn:** needs a login. Ask for the text, or look for the same job on the company's own careers page.
- **Personio, Recruitee, BambooHR, Factorial** and similar: try the page first; most render the description in the HTML.

## Data sites

- **Glassdoor** and **Crunchbase** answer 403 to automated requests. Use web search results and give the user the links.
- **Dealroom**, **Wellfound**, **Latka**, **LeadIQ** and similar aggregators often show headcount and funding in search snippets. They're estimates and often disagree.
