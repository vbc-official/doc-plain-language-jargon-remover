#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
