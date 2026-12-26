# Daily job search for Ya Gao

The local user crontab runs `scripts/run_daily_job_search.sh` at **09:00 every
day**, using the host's **Europe/Helsinki** timezone. This requires the computer
and WSL to be running with the cron service active. It does not run in ChatGPT
Cloud, and missed runs while the computer is off are not replayed.

## Search and match rules

`config/ya-gao-daily.json` contains the search locations, terms, source selection,
matching rules, request budget and Linear destination. It targets internships and
full-time positions across AI scientist, AI engineer, forward deployed/deployment
engineer, agent engineer/scientist, applied scientist and machine learning engineer.
AI cloud engineers, GPU cluster engineers and HPC engineers are also searched as
potential weak infrastructure matches. LLM post-training, RL, distillation,
reasoning, long context and knowledge adaptation
remain covered. Applied roles can also match RAG, agent application engineering,
ML/model engineering and evaluation/data pipelines, without requiring SFT or RL.
Europe receives priority;
strong matches from other configured markets are retained. The market sample
includes Finland, UK, France, Germany, Sweden, Switzerland, Canada, China, USA,
Singapore, Australia, India, UAE, Brazil and South Africa. It is not every country.

The runner uses the repository's Python `jobspy.scrape_jobs()` API, requesting
descriptions. Each search runs in a separate subprocess.
The configuration retains 33 original searches and expands `role_searches` into
eleven role queries across 15 markets: **198 searches**, with 10 results per search,
a seven-day discovery window, one worker and five seconds between searches. Each
role search accepts both internships and full-time listings; there is no source-level
employment-type restriction. A dedicated LLM research-intern search remains in each
original market. The cron deadline is 240 minutes. With 56 LinkedIn workers at
75 seconds, 142 Indeed workers at 60 seconds and 198 five-second pauses, collection
can take about 229 minutes before publication and other overhead.

The profile's `linkedin_rate_control` applies to LinkedIn-only searches. The runner
spaces search and detail requests at least five seconds apart. Successful details
are cached for 24 hours by job ID, description format and country setting.
Duplicate URLs retain a substantive description if a later record falls below
the profile's minimum length. This duplicate rule applies to all daily profiles.

A 429 stops further LinkedIn requests in the worker without retrying. Remaining
cards can still use cached details. The cooldown lasts at least 300 seconds or
longer if requested by `Retry-After`. Searches encountered during cooldown are
skipped and reported, without a catch-up pass. After three consecutive throttled
searches, LinkedIn is suspended for the rest of the run. A completed search
without a source error or 429 resets the streak. Indeed continues independently.

Manual and scheduled runs share `linkedin.sqlite3` under the profile output
directory, protected by the existing run lock. Keep this file between runs.
Check `source-reports.json` for `linkedin_control` request, cache hit and skipped
detail counts, plus the pause reason when applicable. The triggering detail
failure is recorded separately in warnings. A skipped search has zero requests
and a source error.

Strong-match ticket creation requires a substantive description, AI/ML relevance, at
least two matching technical topics and a score of at least six. Research/scientist
and explicitly AI/ML/agent/forward-deployed engineering titles receive the same
two-point role bonus. The score is a
transparent keyword heuristic, not semantic or eligibility verification. Roles
with missing details, insufficient employment-type evidence, unsupported
specializations, or low scores remain in the scored-results file for manual review.
Law/sales false positives, principal/director roles and non-intern contract-only
positions are excluded. Explicit permanent contract status is still checked by a
human; full-time is not described as proof of a permanent contract.

Weak matches have a separate configurable tier, scoring **2–5 points**:

- Public cloud roles need AI relevance and AWS, Azure, Google Cloud/GCP, or another
  configured public platform, with AI workload/model/service evidence. Generic
  cloud/web hosting or merely using an AI coding assistant is insufficient.
- Large-scale compute roles can match HPC, SLURM, GPU/compute/training clusters,
  supercomputing or multi-node compute, even without LLM wording.
- Docker, Kubernetes, Linux or Bash alone are only supporting signals; they do not
  qualify a job without a cloud/compute match. The CV supports AWS, Google Cloud,
  Docker, Bash, SLURM and multi-GPU training; it does not establish Kubernetes,
  Terraform, Azure specialization or cluster-operations expertise.
- Infrastructure titles stay in the weak tier even if their descriptions mention
  many core AI topics. Cloud keywords in an otherwise strong research role do not
  downgrade that research role.

Weak matches retain description, freshness, employment-type and exclusion checks.
The runner sorts strong matches before weak matches, then favors Europe and score
within each tier. Up to **two of the existing ten creation slots** are reserved for
distinct weak matches; at least one strong candidate is kept when both tiers are
available. With no weak candidates, all ten slots remain available to strong roles.
Unused candidates stay queued. Weak matches alone produce at most two issues/run.

Missing dates do not mean a listing is fresh. Known postings older than 45 days
are excluded from automatic creation. Source date filters can hide older rolling
internships; adjust `hours_old` if wider coverage is wanted. Vacancy closure,
visa/sponsorship, required languages, degree eligibility, seniority and start dates
must be checked before applying. Intern availability is throughout 2027; permanent
start can be earlier or after expected PhD completion in Dec 2027–Mar 2028.

## Linear behavior

- Team: JOB; project: Job Applications.
- Assignee: `gyshireen` (confirmed by the user; display name 小小宝).
- State: Backlog; priority: Low, following the template default.
- Template: Job Tracking, applied through its UUID via the Linear API.
- Matching Score is the first form field in Job Tracking. It is optional for manual
  users of the shared template; the daily pipeline always supplies a score at the
  very top of its issue body, for example `8 points — Strong match` or
  `3 points — Weak match`.
- Scores are weighted screening points, not percentages or hiring probabilities.
  Strong scores require at least six points and two core topics; weak scores are
  capped at five. The body lists matching evidence and experience gaps.
- The body also retains Company, Date, Job Description and Suggested Actions sections.
  Date is explicitly a tracking date, not an application submission date.
- Each issue includes the listing link, research-topic evidence and preparation
  checklist. No job applications are submitted.
- At most ten new issues are created per run. Remaining candidates are queued and
  re-evaluated in subsequent runs.

The runner paginates existing JOB issues (including archived records), compares
source/direct URLs and employer/title/city identity, and seeds the first-round 21
issues from `docs/yagao/first-round-issues.md`. It keeps a persistent local
ledger and locks overlapping runs. Before each mutation it journals a UUIDv4; a
timeout or lost response is reconciled on the next run and reuses the same UUID
instead of blindly retrying with a new issue ID. Local created records also prevent
recreation after an issue is moved, canceled or deleted. Cross-board deduplication
is conservative; changed titles or location labels can still require manual review.

The personal API key is stored in
`/home/kai/.config/jobspy/ya-gao-linear.env`, outside Git, with file mode 600 in a
directory with mode 700. `LINEAR_API_KEY` in the environment can override it. The
script never prints the key. Credentials are not shell-sourced. API calls have a
45-second timeout and stop publishing on errors; already collected matches remain
available for review/retry. Do not copy the credential into the project or logs.

## Inspect and run

```sh
# Preview configuration: no scraping or Linear writes.
.venv/bin/python scripts/daily_job_search.py --config config/ya-gao-daily.json

# Scrape and score without Linear writes.
.venv/bin/python scripts/daily_job_search.py --config config/ya-gao-daily.json --collect

# Scrape, score, deduplicate and publish strong new matches.
.venv/bin/python scripts/daily_job_search.py --config config/ya-gao-daily.json --run

# Offline scoring of a saved CSV: no source requests or Linear writes.
.venv/bin/python scripts/daily_job_search.py --config config/ya-gao-daily.json \
  --input output/ya-gao-round1/all-results.csv

# Inspect the installed schedule and cron service.
crontab -l
service cron status
```

`output/ya-gao-daily/cron.log` contains cron stdout/stderr. Read
`output/ya-gao-daily/latest-summary.json` for the latest run's mode, timestamp,
counts, created issue links and publication error (if any). Summaries distinguish
`strong_candidates`, `weak_candidates` and `eligible_candidates`. Per-run source
responses, scored results, matches and summaries are retained under `runs/`.
These outputs, pending candidates and the ledger are ignored by Git; keep the
ledger and pending queue when cleaning old reports. Logs/reports are retained
without automatic deletion; inspect disk usage periodically.

To pause, remove only the marked `jobspy-ya-gao-daily` block from `crontab -e`.
`cron/ya-gao-daily.cron` records the installed entry; do not install it by replacing
an existing crontab wholesale. If the host timezone changes, update the schedule;
setting `TZ` inside the wrapper changes timestamps, not cron's trigger timezone.

## Validation

The first live API validation created the genuine Mistral AI Scientist candidate
as JOB-84, with Backlog, gyshireen, project and applied-template metadata confirmed
in the mutation response. Repeating the same input created zero additional issues.
Offline tests cover strong matches, false positives, employment types, missing
descriptions, URL/semantic deduplication, creation caps, missing credentials and
reconciliation after a mutation response is lost.

API contract references:
[Linear API getting started](https://linear.app/developers/graphql?noRedirect=1),
[issue creation input schema](https://studio.apollographql.com/public/Linear-API/variant/current/schema/reference/inputs/IssueCreateInput),
[issue templates](https://linear.app/docs/issue-templates).

The broader-role update retained the original searches and added eight role families
across all 15 configured markets. On the saved 160-candidate sample, the previous
profile accepted 17 candidates and the expanded rules accepted 39. A read-only
live check of AI engineer (Finland), forward deployed engineer (UK) and agent
scientist (UK) returned 30 listings, with six passing the updated matching rules;
those checks did not publish new tickets.

The weak-infrastructure update added AI public-cloud and compute-cluster screening,
with scores at the top of every new automated ticket. The live sample initially
returned ten UK listings; final filtering accepted three strong and three weak
candidates, and rejected a generic cloud role whose only AI evidence was assisted
coding. The Finland HPC query returned zero rows without recorded source errors.
The JPMorganChase applied AI/ML cloud software role was published as JOB-85,
scoring 3 points (Weak match), to verify creation with the updated template.
Existing issues are not automatically backfilled when the shared template changes.

## Personal branch persistence

The `yagao` branch preserves this profile, the personal cron wrapper and schedule,
the issue index, and the editable CV plus original PDF under `resumes/ya-gao/`.
The Linear API credential remains outside Git. Generated search reports, caches,
logs and the runtime ledger remain ignored. Existing JOB issues can rebuild remote
deduplication after a fresh checkout. The generic runner is maintained separately
in the reusable scheduled-search change.
