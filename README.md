# Editing Complex Technical Text into Plain, Accessible English (Biên tập văn bản kỹ thuật phức tạp sang ngôn ngữ phổ thông dễ hiểu)

> **Category / Danh mục:** Technical & Business Writing | **Repository:** `vbc-official/doc-plain-language-jargon-remover` | **License:** MIT

- **EN:** Rewrites dense, jargon-heavy technical, legal, or bureaucratic prose into plain, accessible English while preserving 100% of the factual and technical accuracy.
- **VI:** **Biên tập văn bản kỹ thuật phức tạp sang ngôn ngữ phổ thông dễ hiểu** - Viết lại văn bản kỹ thuật, pháp lý hoặc hành chính nặng thuật ngữ sang ngôn ngữ tự nhiên, dễ tiếp cận mà vẫn bảo toàn 100% độ chính xác chuyên môn.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Editing Complex Technical Text into Plain, Accessible English** (**Biên tập văn bản kỹ thuật phức tạp sang ngôn ngữ phổ thông dễ hiểu**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Translating engineering specs, compliance text, or academic findings for non-specialist stakeholders or end users.
- Simplifying product UI copy, help center articles, or customer-facing policy explanations.
- Auditing drafts for passive voice, nominalizations, and unnecessary acronyms.

**Sample Prompts (EN / VI):**
- *"Use `doc-plain-language-jargon-remover` to execute Editing Complex Technical Text into Plain, Accessible English for my current project."*
- *"Áp dụng skill `doc-plain-language-jargon-remover` (Biên tập văn bản kỹ thuật phức tạp sang ngôn ngữ phổ thông dễ hiểu) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Editing Complex Technical Text into Plain, Accessible English."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Clarity without dumbing down: preserve exact technical meaning while replacing insider jargon with everyday words.
- Active voice and concrete subjects: show who does what to whom instead of hiding actors behind passive constructions.
- Short sentences, one idea each: aim for an average sentence length of 14-18 words.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Source Text** | The original technical, legal, or academic passage to simplify. |
| **Target Audience** | Reader profile (e.g., general consumers, business executives, junior developers) and reading context. |
| **Must-Keep Terms** | Required legal, brand, or technical terms that cannot be altered (must be defined if kept). |
| **Target Tone** | Helpful, authoritative, conversational, or neutral-informative. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Source Text": "<The original technical, legal, or academic passa>",
  "Target Audience": "<Reader profile (e.g., general consumers, busines>",
  "Must-Keep Terms": "<Required legal, brand, or technical terms that c>",
  "Target Tone": "<Helpful, authoritative, conversational, or neutr>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Identify Technical Accuracy Anchors
  - Highlight all numbers, conditions, exceptions, and mandatory terms in the source text that must remain factually identical.
  - Flag ambiguous terms in the original that need clarification before rewriting.

### Step 2: Eliminate Nominalizations and Passive Voice
  - Convert buried noun-verbs ('perform an evaluation of', 'utilization of') into strong direct verbs ('evaluate', 'use').
  - Rewrite passive sentences ('The request is validated by the gateway') into active voice ('The gateway validates the request').

### Step 3: Translate or Define Jargon and Acronyms
  - Replace insider jargon with plain equivalents where meaning is identical (e.g., 'latency' -> 'delay' or 'response time' for non-technical readers).
  - If a technical term must stay, define it inline in 5-8 words on first use.

### Step 4: Break Up Dense Sentences and Paragraphs
  - Split multi-clause sentences (> 25 words) into two crisp sentences or a short bulleted list for conditional rules ('If X, do Y').
  - Use 'you' and 'we' directly when addressing customers or users.

### Step 5: Verify Semantic Fidelity
  - Compare the rewritten version side-by-side against the original to ensure zero loss of constraints, edge cases, or legal/technical precision.
  - Run a quick readability check (target Flesch-Kincaid Grade 7-10 for general audiences).

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Sentence Cap: Keep 90% of sentences under 22 words; break any sentence with 3+ commas.
- Verb-First Swap: Replace 'make a decision' -> 'decide', 'give assistance to' -> 'help', 'in order to' -> 'to'.
- Condition Table Rule: Whenever a paragraph contains 3 or more 'if/unless/except' clauses, convert it into an If/Then table or bullet list.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Oversimplifying so far that critical edge cases, limits, or disclaimers disappear.
- [!] Replacing one piece of jargon with an equally vague buzzword.
- [!] Keeping 5-line paragraphs unbroken in help center or UI documentation.

### Verification Checklist
- [ ] Rewritten plain-language text tailored to the target audience.
- [ ] Glossary or inline definitions for any retained technical/legal terms.
- [ ] 100% of original facts, numbers, and conditions preserved.
- [ ] Passive voice, nominalizations, and sentences > 25 words minimized.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/doc-plain-language-jargon-remover.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\doc-plain-language-jargon-remover` (Windows) or `~/.gemini/config/plugins/doc-plain-language-jargon-remover` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/doc-plain-language-jargon-remover/` into `.agents/skills/doc-plain-language-jargon-remover` or `.claude/skills/doc-plain-language-jargon-remover`.

### Repository Layout / Cấu trúc tệp
```text
doc-plain-language-jargon-remover/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/doc-plain-language-jargon-remover/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
