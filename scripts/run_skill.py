#!/usr/bin/env python3
"""Python runner and input validator for doc-plain-language-jargon-remover."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "414",
  "slug": "doc-plain-language-jargon-remover",
  "title": "Editing Complex Technical Text into Plain, Accessible English",
  "description": "Rewrites dense, jargon-heavy technical, legal, or bureaucratic prose into plain, accessible English while preserving 100% of the factual and technical accuracy.",
  "category": "Technical & Business Writing",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Source Text",
      "detail": "The original technical, legal, or academic passage to simplify."
    },
    {
      "field": "Target Audience",
      "detail": "Reader profile (e.g., general consumers, business executives, junior developers) and reading context."
    },
    {
      "field": "Must-Keep Terms",
      "detail": "Required legal, brand, or technical terms that cannot be altered (must be defined if kept)."
    },
    {
      "field": "Target Tone",
      "detail": "Helpful, authoritative, conversational, or neutral-informative."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Identify Technical Accuracy Anchors",
      "actions": [
        "Highlight all numbers, conditions, exceptions, and mandatory terms in the source text that must remain factually identical.",
        "Flag ambiguous terms in the original that need clarification before rewriting."
      ]
    },
    {
      "stepTitle": "Eliminate Nominalizations and Passive Voice",
      "actions": [
        "Convert buried noun-verbs ('perform an evaluation of', 'utilization of') into strong direct verbs ('evaluate', 'use').",
        "Rewrite passive sentences ('The request is validated by the gateway') into active voice ('The gateway validates the request')."
      ]
    },
    {
      "stepTitle": "Translate or Define Jargon and Acronyms",
      "actions": [
        "Replace insider jargon with plain equivalents where meaning is identical (e.g., 'latency' -> 'delay' or 'response time' for non-technical readers).",
        "If a technical term must stay, define it inline in 5-8 words on first use."
      ]
    },
    {
      "stepTitle": "Break Up Dense Sentences and Paragraphs",
      "actions": [
        "Split multi-clause sentences (> 25 words) into two crisp sentences or a short bulleted list for conditional rules ('If X, do Y').",
        "Use 'you' and 'we' directly when addressing customers or users."
      ]
    },
    {
      "stepTitle": "Verify Semantic Fidelity",
      "actions": [
        "Compare the rewritten version side-by-side against the original to ensure zero loss of constraints, edge cases, or legal/technical precision.",
        "Run a quick readability check (target Flesch-Kincaid Grade 7-10 for general audiences)."
      ]
    }
  ],
  "rules": [
    "Sentence Cap: Keep 90% of sentences under 22 words; break any sentence with 3+ commas.",
    "Verb-First Swap: Replace 'make a decision' -> 'decide', 'give assistance to' -> 'help', 'in order to' -> 'to'.",
    "Condition Table Rule: Whenever a paragraph contains 3 or more 'if/unless/except' clauses, convert it into an If/Then table or bullet list."
  ],
  "pitfalls": [
    "Oversimplifying so far that critical edge cases, limits, or disclaimers disappear.",
    "Replacing one piece of jargon with an equally vague buzzword.",
    "Keeping 5-line paragraphs unbroken in help center or UI documentation."
  ],
  "checklist": [
    "Rewritten plain-language text tailored to the target audience.",
    "Glossary or inline definitions for any retained technical/legal terms.",
    "100% of original facts, numbers, and conditions preserved.",
    "Passive voice, nominalizations, and sentences > 25 words minimized."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
