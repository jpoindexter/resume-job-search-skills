# Dispatcher contract

## Agent interface

Use `$resume <task>` in Codex or `/resume <task>` in command-driven environments. The router captures the target, evidence, output, constraints, and done criterion before selecting one primary skill and up to three companions.

Routing is intentionally small:

- A tailoring request normally loads role targeting, evidence ledger, tailoring, and document QA.
- A gap question normally loads risk framing plus the evidence ledger.
- A salary question loads compensation and role targeting.
- A broad application request starts with application strategy and adds only the prerequisite modules.

Leaf skills produce the requested decision or artifact. The router must not stop at naming frameworks.

## Terminal interface

`resume-skills list` prints every route.

`resume-skills route <task>` ranks routes using transparent phrase matching and includes the evidence ledger automatically when tailoring, impact-bullet, or risk-framing work is selected. Only `--limit 1` may return two routes, because the primary route cannot drop its mandatory evidence guard; all other limits remain hard caps.

`resume-skills prompt <task>` prints a ready-to-paste `$resume` prompt with the routed skill names and evidence boundary.

The command reads only its bundled `routes.json`. It does not read resumes, inspect the clipboard, call a model, or use the network.

## Exit behavior

- Help, list, route, and prompt return exit code `0` on success.
- Invalid syntax returns the argument parser's nonzero exit code.
- Installation checking fails when a global link is missing or points to another source.
