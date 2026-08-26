#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
mode="${1:-install}"
target_home="${RESUME_SKILLS_TARGET_HOME:-${HOME:?HOME is required}}"

if [[ "$mode" != "install" && "$mode" != "--check" ]]; then
  echo "Usage: ./install.sh [--check]" >&2
  exit 2
fi

resolve_target() {
  local target_path="$1"
  local raw_target
  raw_target="$(readlink "$target_path")"
  if [[ "$raw_target" != /* ]]; then
    raw_target="$(dirname "$target_path")/$raw_target"
  fi
  printf '%s/%s\n' \
    "$(cd "$(dirname "$raw_target")" 2>/dev/null && pwd -P)" \
    "$(basename "$raw_target")"
}

source_identity() {
  local source_path="$1"
  printf '%s/%s\n' \
    "$(cd "$(dirname "$source_path")" && pwd -P)" \
    "$(basename "$source_path")"
}

resume_command_owned() {
  local actual_path expected_path
  actual_path="$(command -v resume-skills 2>/dev/null || true)"
  [[ -n "$actual_path" ]] || return 1
  if command -v uv >/dev/null 2>&1 && uv tool list | grep -q '^resume-job-search-skills '; then
    expected_path="$(uv tool list --show-paths | awk '$1 == "-" && $2 == "resume-skills" {gsub(/[()]/, "", $3); print $3; exit}')"
    [[ -n "$expected_path" && "$actual_path" == "$expected_path" ]]
    return
  fi
  if python3 -m pip show resume-job-search-skills >/dev/null 2>&1; then
    expected_path="$(python3 -m site --user-base)/bin/resume-skills"
    [[ "$actual_path" == "$expected_path" ]]
    return
  fi
  return 1
}

preflight_item() {
  local source_path="$1"
  local target_path="$2"
  if [[ -L "$target_path" ]]; then
    [[ "$(resolve_target "$target_path")" == "$(source_identity "$source_path")" ]] || {
      echo "CONFLICT $target_path points to $(resolve_target "$target_path")" >&2
      return 1
    }
  elif [[ -e "$target_path" ]]; then
    echo "CONFLICT $target_path already exists" >&2
    return 1
  fi
}

link_item() {
  local source_path="$1"
  local target_path="$2"

  if [[ -L "$target_path" ]]; then
    local resolved_source resolved_target raw_target
    resolved_source="$(source_identity "$source_path")"
    resolved_target="$(resolve_target "$target_path")"
    if [[ "$resolved_target" == "$resolved_source" ]]; then
      echo "OK      $target_path"
      return
    fi
    echo "CONFLICT $target_path points to ${resolved_target:-a missing target}" >&2
    return 1
  fi
  if [[ -e "$target_path" ]]; then
    echo "CONFLICT $target_path already exists" >&2
    return 1
  fi
  if [[ "$mode" == "--check" ]]; then
    echo "MISSING  $target_path" >&2
    return 1
  fi
  mkdir -p "$(dirname "$target_path")"
  ln -s "$source_path" "$target_path"
  echo "LINKED   $target_path"
}

failures=0
if [[ "$mode" == "install" ]]; then
  if command -v resume-skills >/dev/null 2>&1; then
    if ! resume_command_owned; then
      echo "CONFLICT resume-skills command belongs to another installation" >&2
      failures=$((failures + 1))
    fi
  fi
  for skill_dir in "$repo_dir"/skills/*; do
    [[ -d "$skill_dir" ]] || continue
    skill_name="$(basename "$skill_dir")"
    for root in "$target_home/.codex/skills" "$target_home/.claude/skills" "$target_home/.agents/skills"; do
      preflight_item "$skill_dir" "$root/$skill_name" || failures=$((failures + 1))
    done
  done
  preflight_item "$repo_dir/commands/resume-codex.md" "$target_home/.codex/prompts/resume.md" || failures=$((failures + 1))
  preflight_item "$repo_dir/commands/resume-claude.md" "$target_home/.claude/commands/resume.md" || failures=$((failures + 1))
  if (( failures > 0 )); then
    echo "Preflight failed; no installation changes were made." >&2
    exit 1
  fi
fi

for skill_dir in "$repo_dir"/skills/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  for root in "$target_home/.codex/skills" "$target_home/.claude/skills" "$target_home/.agents/skills"; do
    link_item "$skill_dir" "$root/$skill_name" || failures=$((failures + 1))
  done
done

link_item "$repo_dir/commands/resume-codex.md" "$target_home/.codex/prompts/resume.md" || failures=$((failures + 1))
link_item "$repo_dir/commands/resume-claude.md" "$target_home/.claude/commands/resume.md" || failures=$((failures + 1))

if (( failures > 0 )); then
  echo "Installation check failed with $failures conflict(s) or missing target(s)." >&2
  exit 1
fi

if [[ "$mode" == "install" ]]; then
  if command -v uv >/dev/null 2>&1; then
    if uv tool list | grep -q '^resume-job-search-skills '; then
      uv tool install --editable --force "$repo_dir"
    else
      uv tool install --editable "$repo_dir"
    fi
  else
    python3 -m pip install --user --editable "$repo_dir"
  fi
  echo "Installed skills plus the resume-skills terminal command."
else
  command -v resume-skills >/dev/null 2>&1 || {
    echo "MISSING  resume-skills command is not on PATH" >&2
    exit 1
  }
  resume_command_owned || {
    echo "CONFLICT resume-skills command is not owned by resume-job-search-skills" >&2
    exit 1
  }
  resume-skills --version
fi
