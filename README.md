# Resume Job Search Skills

A modular, evidence-safe skill package for resume tailoring and application work. It turns recruiter advice into operational workflows without copying raw transcripts or permitting invented career claims.

The package has two entry points:

- `$resume` or `/resume` inside a supported agent environment.
- `resume-skills` in Terminal for listing, routing, and generating a ready-to-paste prompt.

## What is included

| Skill | Job |
|---|---|
| `resume` | Route broad requests to the smallest useful skill set. |
| `resume-role-targeting` | Translate a posting into business problems, evidence needs, and apply/skip gates. |
| `resume-evidence-ledger` | Lock factual claims, sources, allowed wording, and do-not-claim boundaries. |
| `resume-tailoring` | Tailor emphasis and language while preserving truth and reverse chronology. |
| `resume-impact-bullets` | Write outcome-first XYZ/HERO-style bullets from verified evidence. |
| `resume-risk-framing` | Clarify gaps, layoffs, pivots, short tenures, and title mismatches. |
| `resume-ats-readability` | Check reliable parsing, knockout questions, and fast human scanning. |
| `resume-linkedin-alignment` | Align the resume and LinkedIn while improving recruiter findability. |
| `resume-application-strategy` | Run a focused multi-channel pipeline with timing and stop rules. |
| `resume-cover-letter` | Draft a company-specific letter in evidence-checked layers. |
| `resume-interview-narratives` | Prepare introductions and STAR/CAR/PAR/HERO stories. |
| `resume-compensation` | Research total compensation and avoid premature anchoring. |
| `resume-employer-due-diligence` | Test manager, team, workload, feedback, and growth claims. |
| `resume-document-qa` | Verify PDF/DOCX page count, rendering, extraction, links, and integrity. |

## Evidence policy

Tailoring selects and translates true experience. It does not manufacture fit.

- No invented or silently rounded metrics.
- No fabricated employers, dates, education, credentials, languages, tools, titles, direct reports, or outcomes.
- Team outcomes and personal contribution remain distinct.
- Functional title clarifiers must describe verified work and cannot inflate level.
- Resume history stays reverse chronological unless the user explicitly asks for another structure.
- Document delivery is not called complete until the requested export path and acceptance checks are actually run.

## Install

Requirements: macOS or Linux, Bash, Python 3.9+, and either `uv` or `pip`.

```bash
git clone https://github.com/jpoindexter/resume-job-search-skills.git
cd resume-job-search-skills
./install.sh
```

The installer:

1. Links every skill into `~/.codex/skills`, `~/.claude/skills`, and `~/.agents/skills`.
2. Installs `/resume` command files for Codex and Claude.
3. Installs the `resume-skills` Terminal command with `uv tool` when available, otherwise user-level `pip`.
4. Refuses to overwrite an unrelated existing skill or command link.

Verify an existing installation:

```bash
./install.sh --check
resume-skills --version
```

Restart the agent after installation so its skill inventory refreshes.

## Terminal dispatcher

List the routes:

```bash
resume-skills list
```

Route a task:

```bash
resume-skills route "Tailor my resume for this Head of Design posting and verify the PDF"
```

Generate a prompt to paste into an agent:

```bash
resume-skills prompt "Explain my layoff and career gap without oversharing"
```

The dispatcher is deterministic. It chooses relevant modules; it does not read private resumes or send data anywhere.

## Agent usage

```text
$resume Tailor my master resume to this job description. Keep it to two pages and show the claim map.
```

```text
/resume Decide whether this role is worth applying to before writing anything.
```

```text
$resume Prepare five interview stories from this resume and the role requirements.
```

The router loads one primary skill and up to three companions, then executes the requested artifact rather than returning a catalog.

## Repository structure

```text
resume-job-search-skills/
├── README.md
├── pyproject.toml
├── install.sh
├── commands/
│   ├── resume-codex.md
│   └── resume-claude.md
├── docs/
│   ├── dispatcher.md
│   ├── extraction-method.md
│   ├── prompt-library.md
│   └── transcript-coverage.md
├── examples/
│   └── usage.md
├── skills/
│   ├── resume/
│   └── resume-*/
├── src/resume_skills/
│   ├── cli.py
│   └── routes.json
└── tests/
    └── test_cli.py
```

## Source and privacy

The workflows were distilled from the 33 cleaned Farah Sharghi transcript files supplied locally by the repository owner. The 33 raw VTT files had the same video-ID coverage and were treated as duplicate caption sources. Raw transcripts, candidate resumes, personal contact data, and private application records are not committed.

See [extraction method](docs/extraction-method.md) and [transcript coverage](docs/transcript-coverage.md) for the provenance boundary.

Reusable, evidence-safe versions of the transcript prompt patterns are in the [prompt library](docs/prompt-library.md).

## Development

```bash
PYTHONPATH=src python3 -m unittest discover -s tests -v
bash tests/test_install.sh
python3 /path/to/quick_validate.py skills/resume
```

Validate every skill before publishing. CLI unit tests prove routing behavior only; they do not prove that a generated resume earns interviews.

## License

MIT. Transcript content remains the property of its respective creator and is not included in this repository.

## A task to try

Before tailoring a résumé to a role, connect each proposed achievement to evidence and flag numbers the candidate cannot verify.

Open [resume-evidence-ledger](skills/resume-evidence-ledger/SKILL.md).
