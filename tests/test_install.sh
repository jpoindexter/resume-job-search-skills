#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"

shadow_root="$(mktemp -d)"
mkdir -p "$shadow_root/bin"
ln -s /usr/bin/true "$shadow_root/bin/resume-skills"
if PATH="$shadow_root/bin:$PATH" "$repo_dir/install.sh" --check >/dev/null 2>&1; then
  echo "FAIL: shadowing executable passed ownership check" >&2
  exit 1
fi
echo "PASS: shadowing executable rejected"

conflict_root="$(mktemp -d)"
mkdir -p "$conflict_root/.claude/commands/resume.md"
if RESUME_SKILLS_TARGET_HOME="$conflict_root" "$repo_dir/install.sh" >/dev/null 2>&1; then
  echo "FAIL: conflicting install unexpectedly succeeded" >&2
  exit 1
fi
created_links="$(find "$conflict_root" -type l | wc -l | tr -d ' ')"
if [[ "$created_links" != "0" ]]; then
  echo "FAIL: conflict preflight created $created_links link(s)" >&2
  exit 1
fi
echo "PASS: conflict preflight created no links"
