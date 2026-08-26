# Evidence-safe prompt library

These prompts preserve the useful layered pattern from the source transcripts while closing the fabrication risk. Replace bracketed inputs; never ask a model to research a current company from memory.

## Rank role signals

```text
Using only the job description below, identify the five most important outcomes this hire must deliver. Separate hard gates, core outcomes, supporting signals, and generic expectations. Quote only short phrases needed to support the ranking. Do not infer candidate fit yet.

[JOB DESCRIPTION]
```

## Map candidate evidence

```text
Map the role's five core outcomes to the claim ledger below. Label each match direct, adjacent, transferable, or missing. Do not create metrics, tools, ownership, titles, or domain experience. Recommend apply, apply with an explicit gap, or skip, and explain any hard blocker.

[ROLE SIGNALS]
[CLAIM LEDGER]
```

## Generate bullet options

```text
Create five resume-bullet options from this verified claim. Lead with the outcome when available, identify my actual contribution, translate internal jargon, and keep each option concise. Use a metric only if it appears in the claim. If evidence is missing, insert [EVIDENCE NEEDED] instead of guessing.

[VERIFIED CLAIM]
[TARGET ROLE LANGUAGE]
```

## Tailor a resume

```text
Tailor this reverse-chronological resume to the supplied role. Use only claims in the evidence ledger. Reorder bullets within each job by relevance, but do not reorder employers, inflate titles, or add missing qualifications. Return the revised resume and a line-by-line claim map.

[JOB DESCRIPTION]
[EVIDENCE LEDGER]
[MASTER RESUME]
```

## Layer a cover letter

```text
Draft a concise cover letter from the verified company facts, role description, and claim ledger below. Open with the business problem and contribution rather than generic admiration. Use two or three supported examples. Flag any company or candidate fact that still needs verification.

[VERIFIED COMPANY FACTS]
[JOB DESCRIPTION]
[CLAIM LEDGER]
```

## Proofread without rewriting facts

```text
Proofread the document for spelling, grammar, punctuation, consistency, and ambiguous wording. Do not change dates, titles, employers, metrics, tools, credentials, or ownership. List factual-looking changes separately for human approval.

[DOCUMENT]
```

## Build a Tell Me About Yourself answer

```text
Using the role signals and claim ledger, draft a spoken 60–90 second introduction: professional logline, two relevant proof points, and why this role is the logical next step. Keep biography secondary and do not invent motivation or future plans.

[ROLE SIGNALS]
[CLAIM LEDGER]
```

## Build a senior HERO story

```text
Turn this verified project into a 60–90 second HERO answer: Headline outcome, Effect on the business or user, Rationale and trade-offs, then Operations and execution. Keep team outcomes and my contribution distinct. End with one memorable takeaway.

[VERIFIED PROJECT CLAIM]
[INTERVIEW QUESTION]
```

## Prepare a salary response

```text
Using the current compensation sources, role scope, location, and candidate constraints below, separate base, variable pay, equity, and benefits. Draft one response that asks for the budgeted band first and one researched range response if a number is required. Do not fabricate a competing offer.

[CURRENT SOURCES]
[ROLE AND LEVEL]
[TARGET / FLOOR / WALK-AWAY]
```

## Evaluate a hiring manager

```text
Select four evidence-seeking questions for this interview stage and my stated risks. Ask for specific past examples, not opinions. For each question, explain what strong evidence, weak evidence, and a useful follow-up would look like without assuming that a vague answer proves bad intent.

[INTERVIEW STAGE]
[RISKS]
```
