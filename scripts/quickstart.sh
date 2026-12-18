#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="414"
SKILL_SLUG="doc-plain-language-jargon-remover"
REPO_URL="https://github.com/vbc-official/doc-plain-language-jargon-remover.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Source Text" "The original technical, legal, or academic passage to simplify."
  printf '  - %s: %s\n' "Target Audience" "Reader profile (e.g., general consumers, business executives, junior developers) and reading context."
  printf '  - %s: %s\n' "Must-Keep Terms" "Required legal, brand, or technical terms that cannot be altered (must be defined if kept)."
  printf '  - %s: %s\n' "Target Tone" "Helpful, authoritative, conversational, or neutral-informative."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Rewritten plain-language text tailored to the target audience."
  printf '%s\n' "2. [ ] Glossary or inline definitions for any retained technical/legal terms."
  printf '%s\n' "3. [ ] 100% of original facts, numbers, and conditions preserved."
  printf '%s\n' "4. [ ] Passive voice, nominalizations, and sentences > 25 words minimized."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Identify Technical Accuracy Anchors"
  printf '   - %s\n' "Highlight all numbers, conditions, exceptions, and mandatory terms in the source text that must remain factually identical."
  printf '   - %s\n' "Flag ambiguous terms in the original that need clarification before rewriting."
  printf '%s\n' "2. Eliminate Nominalizations and Passive Voice"
  printf '   - %s\n' "Convert buried noun-verbs ('perform an evaluation of', 'utilization of') into strong direct verbs ('evaluate', 'use')."
  printf '   - %s\n' "Rewrite passive sentences ('The request is validated by the gateway') into active voice ('The gateway validates the request')."
  printf '%s\n' "3. Translate or Define Jargon and Acronyms"
  printf '   - %s\n' "Replace insider jargon with plain equivalents where meaning is identical (e.g., 'latency' -> 'delay' or 'response time' for non-technical readers)."
  printf '   - %s\n' "If a technical term must stay, define it inline in 5-8 words on first use."
  printf '%s\n' "4. Break Up Dense Sentences and Paragraphs"
  printf '   - %s\n' "Split multi-clause sentences (> 25 words) into two crisp sentences or a short bulleted list for conditional rules ('If X, do Y')."
  printf '   - %s\n' "Use 'you' and 'we' directly when addressing customers or users."
  printf '%s\n' "5. Verify Semantic Fidelity"
  printf '   - %s\n' "Compare the rewritten version side-by-side against the original to ensure zero loss of constraints, edge cases, or legal/technical precision."
  printf '   - %s\n' "Run a quick readability check (target Flesch-Kincaid Grade 7-10 for general audiences)."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Sentence Cap: Keep 90% of sentences under 22 words; break any sentence with 3+ commas."
  printf '  * %s\n' "Verb-First Swap: Replace 'make a decision' -> 'decide', 'give assistance to' -> 'help', 'in order to' -> 'to'."
  printf '  * %s\n' "Condition Table Rule: Whenever a paragraph contains 3 or more 'if/unless/except' clauses, convert it into an If/Then table or bullet list."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
