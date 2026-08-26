# Usage examples

## Choose the correct workflow before writing

```bash
resume-skills route "Should I apply to this role, and which gaps are hard blockers?"
```

Expected route: `resume-role-targeting`, usually with `resume-application-strategy` or `resume-risk-framing` when those phrases are present.

## Tailor and verify

```bash
resume-skills prompt "Tailor my master resume to this role, preserve reverse chronology, and verify a two-page PDF"
```

The generated prompt should include `resume-tailoring`, `resume-evidence-ledger`, and `resume-document-qa` when the task terms match.

## Explain a transition

```text
$resume Explain my layoff and six-month caregiving gap in the resume and interview without disclosing personal details.
```

The router should use risk framing and the evidence ledger. A safe result states only verified context and current readiness.

## Prepare senior interview stories

```text
$resume Build five 60–90 second HERO stories from this claim ledger for the role's core outcomes.
```

Each story should lead with the outcome, explain why it mattered, show judgment and trade-offs, then cover execution.

## Evaluate the employer

```text
$resume Give me four evidence-seeking questions for the final hiring-manager interview, focused on feedback, workload, growth, and team exits.
```

The result should ask for specific past examples and help interpret the evidence without assuming that vague answers are automatically malicious.
