---
name: plain-writing
description: Write engineering text a busy reader gets in one pass - issues, PR descriptions, commit bodies, digests and summaries. Called by name (/plain-writing).
disable-model-invocation: true
---

# Plain writing

Write so the reader can act after the first two lines. The reader decides what happens
next, reads between other work and doesn't know internal names. Someone fixing the
problem also needs paths and specifics, but they read further, so the opening is for the
decider.

## Rules

1. Lead with the point. The first sentence says what happened or what to do, and why it
   matters: who it hit, how often, what it costs. Background comes after, if at all.
2. Meet the targets below. Title limits are hard. If you're well over a word count, cut
   sentences instead of packing more into each.
3. Use plain words, and explain a term the first time ("the linter, which checks code
   for mistakes before it runs"). Put code names in backticks, only where the reader
   will act on them, and never in the first sentence.
4. Give numbers, not adjectives: "4 of 65 runs", "$6.19", "1.5 MB".
5. Show evidence: the test result, log line or before and after. "Verified" with nothing
   under it says nothing.
6. Make one recommendation. Ask the reader only what they alone can decide; answer the
   rest from the code, the docs or a test.
7. Reread as the reader and delete every sentence that doesn't change what they do next.
   Then check the title and first sentence; some will read nothing else.

## Targets

| Output | Target |
|---|---|
| Issue or PR title | 70 characters, imperative ("Let search filter by date") |
| Digest item | 2 lines: the action, then why it's worth the time |
| Issue body | 250 words before Evidence; 5 evidence bullets |
| PR description | 200 words, not counting pasted output |
| Commit body | 5 lines |
| Chat reply or summary | Bottom line first; 150 words unless asked for more |

## Shapes

Issue:

```markdown
<Why it's worth fixing: who, how often, what it cost.>

## What to change
<One change: file, function, and how to verify it.>

## Why it happens
<The cause, with paths and lines.>

## Evidence
<Counts, costs, dates, log lines. No private data.>
```

When it happens again, update the counts and evidence in place. Comment only what
changed ("+5 failures, 10-15 to 10-19").

PR description:

```markdown
Closes #N

### What
<One or two sentences.>

### How
<The key mechanism or decision, not a file-by-file tour.>

### Validation
<Pasted evidence. For a fix, add how to check it live and what pass and fail look like.>
```

## Cut these

| Pattern | Instead |
|---|---|
| "It's worth noting", "In order to", "This PR aims to" | Say the thing |
| Opening paragraph of context | Start at the consequence |
| Closing summary | Stop |
| Your own bookkeeping (dropped drafts, "no change") | Leave it out |
| Bold bullet leads, emoji, headers on a 3-line note | Plain text |
| Bullets nested three deep, or 10 in a row | Fewer, or a sentence |
| IDs, commit SHAs and label slugs in prose | A date or a plain name |
| "Might", "could potentially" stacked on one claim | One hedge, or none if you checked |

## Before and after

Before, where the reader learns why it matters in the third sentence:

> **Retry handling - cover timeouts, rate limits and partial writes, not just errors**
>
> The sync job has a few gaps in how it retries. These are not ordinary errors. When the
> upload times out, the job reports success and 12 of last week's 40 files are missing.

After:

> **Stop the sync job reporting success when uploads fail**
>
> 12 of last week's 40 files never arrived, and nobody was told: the job treats a timed
> out upload as done.
