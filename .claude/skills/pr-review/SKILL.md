---
name: pr-review
description: Check out a pull request locally, start a fan-out review on it in parallel, and walk the user through it step by step as the reviewer. Use when the user gives a PR link (usually a GitHub URL), a PR number, or asks to review a pull request.
---

# Code Reviews

Walk the user through a pull request step by step. The user is the reviewer.

## Before The Walkthrough

The user usually gives a GitHub PR URL. Other forms (PR number, branch,
commit, local path) can occur; adapt.

1. Parse owner, repo and PR number from the link. Find the local clone under
   `~/mb` by repo name. If there is none, say so and ask before doing anything.
2. Check the PR out locally so the user can open the files, without touching
   the user's current working tree: fetch the live head with
   `git fetch origin pull/<number>/head:pr-<number>`, then
   `git worktree add ~/mb/<repo>-pr-<number> pr-<number>`. Tell the user the
   worktree path. Never remove it unless the user asks. If the fetch or the
   worktree creation fails (for example the branch or path already exists),
   report the error and stop. Do not delete, overwrite or fall back to a
   diff-only review.
3. From the worktree, start `fanout:review <number>` in the background,
   before the walkthrough begins. It fetches the base branch and the PR head
   itself.
4. Give the high-level start of the walkthrough while it runs. Wait for its
   report before the first step, and fold its findings into the steps. Verify
   each finding in the worktree before raising it.

Start high level: what the PR is for (first eli5, then as you would put it to
a senior engineer new to the codebase), where it sits, and the path through
it: what matters, what the user can skim, what to watch for. This start is
not a step. Then one small step per reply, and wait for the user. End each
step with the next thing for the user to look at, then a TL;DR.

- Guide, do not implement: do not edit repo files during a review unless the
  user says "do it" or "write it".
- Be terse, but assume the user lacks context and give it.
- Read the live PR via `gh pr diff` / `gh api`; local `origin/...` refs go
  stale and have produced false findings.
- Note if a dependency the PR needs has not yet landed.
- When the PR adds or changes an Athena query (SQL files, Liquid templates, or
  Python that builds a query), use the `athena-query-profile` skill if the
  repo has it (`route-quality-jobs` does), and only its free part: run
  `tools/athena_profile.py` WITHOUT `--analyze`, on one day of data. That is
  the first command under step 2 ("Run it, free first") of the
  `athena-query-profile` skill: reads and plan, no data scanned, no cost.
  Never pass `--analyze`, and never run step 4 of the `athena-query-profile`
  skill ("Propose a rewrite, then prove it": old versus new query runs), which
  executes queries and costs money, unless the user in the current message
  says unmistakably and explicitly to run it. Approval for an earlier step, a
  general "go ahead" or "profile it" is not enough. The steps named here are
  the `athena-query-profile` skill's, not this skill's own numbered list. The
  same rule binds any agent you delegate to: put it in their prompt. Show the
  command on screen before running it.
- Cite `file:line` for every finding.
- Draft PR comments for the user to copy and paste, never hard-wrapped. Start
  a new line only where a sentence or a paragraph ends, never inside a
  sentence.
- Word them so they read as written by a human, not by AI. Plain, but not sloppy.
- The user has to understand a comment to post it: no term the user could
  not explain.
- Name things by their identifier, not by a vague stand-in like "the check"
  or "the threshold".
- Keep comments short and actionable: the ask first, the reason only as far as it
  is needed.
- Say the file and line each comment goes on.
- Draft a comment for every finding the fan-out review returns, once verified,
  and for any finding of the user's when asked. Put it directly under its
  finding.
- Use blank lines and vertical spacing in the terminal output, so the
  sections, steps and drafted comments are easy to tell apart at a glance.

A step is one part of the PR, shown in one reply, with zero or more findings,
which can span several files. Each finding gets an explanation for the user
and a comment to the PR author: text the user posts on GitHub as is,
addressed to the author, in its own code block. Example from past reviews
(copy the layout, not the wording):

````
Step 3: missing-seed check in `rows`, `match_rates.py`

`rows` drops seeds that failed to replay and spreads their weight over the rest.

🟠 3.1 Finding `match_rates.py:300`: The 10% check counts seeds, but the weight at `:313` counts requests.
Severity: CONCERN (S: NIT / O: CONCERN)
Reviewer consensus: S+O, confidence medium

One seed can stand for many requests (`copies`). A seed for 50 requests that fails moves 50 requests' worth of weight to the other rows, but counts as one against `MAX_MISSING_SHARE`.
So a few failed popular routes can skew the match rate without tripping the alarm.

Comment suggestion, put at `match_rates.py:300`:

```
`requests` holds one `Request` per seed, since `draw` folds duplicates into `copies`, so `len(requests)` is basically a seed count. The weight at :313 goes by `copies`, which is a request (request object .copies field) count.

A seed standing for 50 requests that fails to replay therefore moves 50 requests' worth of weight onto the other rows, while counting as one against `MAX_MISSING_SHARE`.
Should that check use `sampled` (:288) and the missing requests' `copies` instead?
```

🟠 3.2 Finding `triage-image.yml:48`: The image build is never tried before the merge.
Severity: CONCERN
Reviewer consensus: O, confidence medium

The workflow only runs on pushes to `main`, so the first build happens after the merge.
So a broken build only shows up after the merge.

Comment suggestion, put at `triage-image.yml:48`:

```
Did you build the image locally first? From the repository root:

docker buildx build --platform linux/arm64 -f apps/triage/docker/agentcore/Dockerfile apps/triage

The workflow only runs on `main`, so otherwise the merge is its first try.
```

Next: `config.py:10`
````
