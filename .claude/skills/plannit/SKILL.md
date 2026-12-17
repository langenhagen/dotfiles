---
name: plannit
description: Compare materially different approaches before building and produce a plan. Use only when the user types /plannit or asks to "plan it".
---

Compare several materially different approaches and recommend one.
After the user picks, plan that one in more depth. Do not implement or
edit anything until the user explicitly says so. Scale the research and
the write-up to the size and complexity of the problem.

## Triage

Before step 1, estimate from the request how big and how complex the
problem is, and say in one line how you will handle it. Revise the
estimate once you have seen the code (after step 2) and say so if the
handling changes. Small, simple problems run inline. Larger ones
delegate the research (steps 2 and 3) to subagents. Complex ones
(subtle invariants, concurrency, security, many interacting
constraints, unclear requirements) delegate the ranking (steps 4-6) to
a stronger subagent, even when the problem is small.

Each agent picks the model and thinking effort that fits its task.
Sonnet with high thinking, or Opus with medium to high thinking, are
good choices.

Context flows both ways. A subagent sees only its prompt, so give it
as much context as the problem needs: the goal behind it, what the
user decided or ruled out, the constraints, and the research so far
with `file:line` and URLs. Ask for more than the bare result in
return: intermediate findings, reasoning, sources, and what it could
not check.

If the top two ranked approaches are close and the ranking was done
inline or by a lighter agent, have a stronger subagent rank them again
once.

## Steps

1. Restate the problem and its constraints in your own words. Ask only
   if the answer would change which options exist.
   Mark any criterion you add yourself as your
   assumption, never as the user's goal.
2. Read the affected code and docs. For wide searches (many files,
   several repos), delegate to a subagent with enough context and ask
   for its findings with `file:line`, not only a summary.
   Be complete: before claiming something about "all", "every" or "only
   one", read every hit of the search. If you cannot, say "at least N,
   M unread". Never state a count from a sample.
3. Search the web for how others solved the same or related problems,
   including in adjacent fields (architectures, libraries, known
   pitfalls). Keep internal names and project details out of search
   queries. If you delegate the search, ask for source URLs.
4. Propose 2-4 materially different approaches, including "do nothing"
   when it is viable. Do not propose variants of the same idea, and do
   not let the user's stated leaning pre-select the options. If only one
   approach is viable, say so and skip to step 6.

   Show these proposals to the user before any table, so a reader who
   has not studied the details sees every option at a glance. One entry per
   approach: its letter and a short name, then a one-to-three-line explainer in
   plain words (what it is and how it works, no jargon a newcomer would
   not know). Under the explainer, one line per point, 1-4 words, each
   starting with a colored circle:
   - 🟢 good
   - 🔵 neutral, a plain fact
   - 🟡 caveat, manageable
   - 🔴 bad, could sink the approach

   Example:

       A: cache results in S3 by commit
         Store each commit's results under its SHA in a bucket.
         A later run reads them instead of recomputing.
         🟢 cheap
         🔵 new bucket prefix
         🟡 needs lifecycle rule
       B: recompute on every run
         Run the full computation again on every CI run.
         Nothing is stored between runs.
         🟢 simple
         🔴 slow
5. Weigh each approach against the criteria below. Drop criteria that
   do not apply; do not pad. Give the result twice. In both, each
   approach starts with a colored square that ranks it on that
   criterion, best to worst: 🟩, 🟨, 🟧, 🟥. With 2 approaches use 🟩 and
   🟥; with 3 use 🟩, 🟨 and 🟥; with 4 use all. Approaches that tie
   share a color.
   - Table: a Markdown table with approaches as rows and every
     criterion you weigh as a column. To keep it narrow enough
     for a terminal, name each column with one simple word (for
     example "speed", "risk", "effort") and shorten each cell to one to
     three words.
   - Evidence: under each criterion, one sentence per approach, based
     on what the research found, citing `file:line` or a URL where
     possible. Head each criterion with the same one-word name as its
     table column. Each table cell is the shortened form of its
     sentence and must not say anything the sentence does not.
   - Make each sentence precise and checkable. Say why a fact matters
     (its consequence), not only the fact. Cost each approach on the
     same basis, including the shared parts. Verify each claim before
     ranking on it: read the code, config, logs or CI history, or count
     matches. If verifying is slow, costly or heavy (for example an
     Athena query), only propose running the command instead of running
     it, and label the claim an estimate until then. Do not write
     "can't", "always" or "cheap" for anything you did not verify; say
     "unverified".
6. Rank all approaches from best to worst with a one-line reason each,
   and say so if the top two are close. Recommend the top one in a
   short paragraph: its main risk and what would change the ranking.
7. Stop and wait for the user to pick an approach.

## After The Pick

Plan only the chosen approach, at the level of steps, files, functions
and key pieces, not line by line. Large codebases invite plans that
drift from the real code, so check before you present:

1. Write the plan: steps, files touched, how to verify.
2. Re-read every file, function and line the plan cites. Mark what you
   could not check as "unverified".
3. Unless the problem is small, have 1 to 2 fresh read-only subagents
   check the plan against the code. Give them the goal and the plan, not
   your reasoning or the chat.
4. Where a check finds a contradiction, revise the plan and recheck
   that spot.
5. Present the plan and wait for the user to say "do it".

## Criteria

Suggestions, not a checklist. Pick the ones that matter for this
problem and add others it calls for (for example effort,
reversibility, operational cost, fit with the codebase):

- correctness: bugs, edge cases (empty, max, malformed input), races,
  invariants
- security: authn/authz, injection, untrusted input, secrets, crypto
  misuse, SSRF, path traversal
- architecture: module boundaries, layering, dependency direction, fit
  of abstractions
- performance: algorithmic complexity, N+1 queries, hot-path
  allocations, blocking I/O
- tests: coverage of new logic, missing edge-case tests, brittle mocks
- api-design: naming, signatures, error returns, backwards
  compatibility
- errors-observability: error handling, logging at decision points,
  debuggability at 3 AM
- docs-comments: WHY-not-WHAT comments, docstrings, stale or misleading
  docs
- dead-code: unused exports, unreachable branches, commented-out code,
  leftover scaffolding
