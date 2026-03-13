# Pitfalls Research

**Domain:** Claude Code SKILL.md / Newsletter Briefing Automation / Portfolio Demo
**Researched:** 2026-03-13
**Confidence:** HIGH (verified against official Anthropic docs + community patterns)

## Critical Pitfalls

### Pitfall 1: Overexplaining What Claude Already Knows

**What goes wrong:**
SKILL.md bloats with explanations of what newsletters are, how summarization works, or what TLDR means. Every unnecessary token competes with conversation history and user context in the context window. Official docs explicitly state: "Only add context Claude doesn't already have" and recommend challenging each piece with "Does Claude really need this explanation?"

**Why it happens:**
Builders write skills like documentation for humans, not instructions for an agent. The instinct is to be thorough, but Claude already understands journalism, summarization, and formatting. The skill should provide what Claude cannot infer: TLDR's specific voice, structural conventions, and editorial judgment calls.

**How to avoid:**
- Apply the official test to every paragraph: "Can I assume Claude knows this?"
- Keep SKILL.md body under 500 lines (official recommendation)
- Move reference material (style examples, format templates) to separate files using progressive disclosure
- Focus skill content on constraints, preferences, and domain-specific knowledge Claude lacks

**Warning signs:**
- SKILL.md exceeds 200 lines for what is fundamentally a research-summarize-format workflow
- Paragraphs explaining what a newsletter is, how bullet points work, or what "concise" means
- Claude's output quality does not improve when you add more explanation

**Phase to address:**
Phase 1 (Skill Architecture) — establish the information architecture before writing content

---

### Pitfall 2: Fake Composability — Primitives That Only Work Together

**What goes wrong:**
The "composable primitives" (research.md, summarize.md, format.md) are tightly coupled and only make sense when called in sequence. They reference each other's outputs, assume specific data shapes, or share implicit state. This is monolith-in-disguise, not composable architecture. A hiring manager who builds composable systems daily will see through it immediately.

**Why it happens:**
The project spec calls for composable primitives, so builders create the file structure but design the content as one linear pipeline. Each primitive assumes it receives the exact output of the previous step. True composability means each primitive is independently useful and could be recombined in different orders or contexts.

**How to avoid:**
- Each primitive must be useful standalone. `summarize.md` should work on any content, not just output from `research.md`
- Define clear input/output contracts for each primitive (what it expects, what it produces)
- Test each primitive in isolation — can `format.md` format content that did not come from `summarize.md`?
- Design primitives around capabilities (research, summarize, format) not pipeline steps (step 1, step 2, step 3)

**Warning signs:**
- Primitive files reference other primitives by name ("after research.md produces...")
- Cannot describe what a single primitive does without referencing the others
- Removing one primitive would break the others

**Phase to address:**
Phase 1 (Skill Architecture) — composability must be designed before implementation, not bolted on after

---

### Pitfall 3: Wrong SKILL.md Frontmatter — Skill Never Triggers or Triggers Incorrectly

**What goes wrong:**
The skill fails to activate when relevant, or activates when irrelevant, because the `description` field is vague, uses wrong point-of-view, or omits trigger conditions. Official docs warn: "Always write in third person" and "Include both what the Skill does and specific triggers/contexts for when to use it." The `name` field has strict validation: lowercase, hyphens only, max 64 chars, no reserved words like "claude."

**Why it happens:**
Builders treat frontmatter as metadata rather than the primary discovery mechanism. The description is literally how Claude decides whether to invoke the skill from potentially 100+ available skills. A bad description means the skill is invisible or fires at the wrong time.

**How to avoid:**
- Write description in third person: "Researches and drafts TLDR-style newsletter briefings" not "I help you write newsletters"
- Include trigger conditions: "Use when the user asks for a newsletter briefing, tech news summary, or TLDR-style writeup on a topic"
- Include key terms users would naturally say
- Validate name format: lowercase, hyphens, no "claude" or "anthropic"
- Keep description under 1024 characters

**Warning signs:**
- Description says what the skill is, but not when to use it
- Description uses "I" or "you" instead of third person
- Name contains uppercase, underscores, or spaces
- Typing a natural request does not trigger the skill

**Phase to address:**
Phase 2 (Skill Implementation) — frontmatter is the first thing to write and test

---

### Pitfall 4: Example Output That Exposes AI Limitations Instead of Demonstrating Value

**What goes wrong:**
The example briefing in `examples/` contains hallucinated sources, outdated information, generic summaries that could apply to any topic, or a tone that reads like ChatGPT rather than TLDR. The hiring manager reads the example first and decides the skill does not produce useful output. For a portfolio piece, the example IS the demo — if it is not convincing, nothing else matters.

**Why it happens:**
Builders generate the example once and ship it without editing. LLM-generated newsletter content tends toward safe generalities, passive voice, and hedging language — the opposite of TLDR's direct, peer-to-peer tone. Without human editing, the example demonstrates exactly what the hiring manager does NOT want: AI output that needs heavy editing.

**How to avoid:**
- Generate the example using the actual skill, then hand-edit it to be genuinely good
- Verify every claim and source in the example (no hallucinated URLs or dates)
- Compare side-by-side with a real TLDR newsletter issue — does the voice match?
- Include the "TLDR" one-liner bottom line that is the newsletter's signature
- Use real, recent, verifiable tech developments — not placeholder topics

**Warning signs:**
- Example contains phrases like "it remains to be seen," "a testament to," or "in today's rapidly evolving landscape"
- Sources are URLs that do not resolve
- Tone reads as journalistic or corporate rather than builder-to-builder
- Someone familiar with TLDR would not recognize the format

**Phase to address:**
Phase 3 (Example Output) — must be the final polish step, not an afterthought

---

### Pitfall 5: Portfolio Piece That Proves Nothing About the Actual Job

**What goes wrong:**
The project demonstrates generic AI skill-building ability but fails to show understanding of TLDR's specific domain, workflow, and team structure. The job posting says the hire will "connect AI to core systems like HubSpot, Google Drive, Slack, and Sponsy" and "empower non-technical teammates." A skill that only works for engineers in Claude Code does not demonstrate this understanding.

**Why it happens:**
The builder focuses on technical impressiveness (complex architecture, many features) instead of role alignment (composable design, non-technical usability, TLDR domain knowledge). The hiring manager is evaluating "Would this person understand our problems on day one?" not "Can this person write code?"

**How to avoid:**
- README must explicitly connect the skill's design to TLDR's stated needs
- Show awareness of the non-technical user: how would an editor invoke this? What would they need to change?
- Reference how primitives could connect to TLDR's actual systems (Sponsy for sponsorship context, Google Drive for output)
- Design the interface so a non-engineer could understand and use it
- Keep feature count low and quality high — the job posting is for a 24-person team that values shipping over scope

**Warning signs:**
- README reads like a generic technical project rather than a targeted application
- No mention of non-technical users, editorial workflows, or TLDR's systems
- Architecture is impressive but does not map to any real TLDR need
- More than 3 features — scope creep signals lack of focus

**Phase to address:**
Phase 1 (Architecture) and Phase 4 (README/Polish) — alignment must be designed in and communicated clearly

---

## Technical Debt Patterns

| Shortcut | Immediate Benefit | Long-term Cost | When Acceptable |
|----------|-------------------|----------------|-----------------|
| Hardcoding TLDR format in SKILL.md instead of a separate template file | Fewer files, simpler structure | Cannot swap formats, violates composability claim | Never — the whole point is demonstrating composable design |
| Skipping web search in research primitive, using only Claude's training data | Works without tool dependencies | Sources are stale, output is not genuinely useful for a real newsletter | For initial prototype only — must add real research before shipping |
| Single monolithic SKILL.md with no sub-skills | Faster to write | Contradicts the composability thesis of the entire project | Never — composability is the core evaluation criterion |
| Generic description field without trigger conditions | Skill "works" when manually invoked | Fails auto-discovery, looks like the builder did not read the docs | Never — correct frontmatter is table stakes |

## Integration Gotchas

| Integration | Common Mistake | Correct Approach |
|-------------|----------------|------------------|
| Web Search (research primitive) | Assuming web search always returns current, relevant results | Design the research primitive to handle stale/irrelevant results gracefully; include fallback to Claude's training knowledge with explicit "confidence: lower" flagging |
| Progressive disclosure (sub-skill files) | Nesting references more than one level deep (SKILL.md -> file A -> file B) | Official docs warn Claude may only partially read deeply nested files. Keep all references one level deep from SKILL.md |
| File path references in SKILL.md | Using Windows-style backslashes (`skills\research.md`) | Always use forward slashes (`skills/research.md`) — official anti-pattern warning |
| Argument passing ($ARGUMENTS) | Not including `$ARGUMENTS` placeholder, so user input gets appended awkwardly | Explicitly place `$ARGUMENTS` where topic and audience should appear in the skill flow |

## Performance Traps

| Trap | Symptoms | Prevention | When It Breaks |
|------|----------|------------|----------------|
| SKILL.md too verbose | Slow responses, context window crowding, Claude dropping instructions from earlier in conversation | Keep under 500 lines, use progressive disclosure | When SKILL.md + conversation exceeds ~60% of context window |
| Too many sub-skills loaded simultaneously | All primitives loaded into context even when only one is needed | Each primitive should be loaded on-demand, not pre-loaded. Use references from SKILL.md so Claude reads only what is needed | With 5+ primitives all loaded at once |
| Expensive web search in every invocation | Slow briefing generation, high latency | Make web search optional or cache-aware; allow user to provide sources directly as an alternative | When user wants quick iteration on formatting/tone without waiting for research |

## Security Mistakes

| Mistake | Risk | Prevention |
|---------|------|------------|
| Including API keys or tokens in SKILL.md or sub-skill files | Credentials committed to git, exposed in the portfolio repo | Use environment variable references only; add `.env` to `.gitignore`; verify no secrets before pushing |
| Skill with overly broad `allowed-tools` | Claude could execute destructive commands during skill execution | Scope `allowed-tools` to only what is needed (e.g., `Read, Grep, Glob, WebSearch`) |
| Example output containing real people's contact info or private data | Privacy violation in a public portfolio repo | Use only public information in examples; review example output for PII before committing |

## UX Pitfalls

| Pitfall | User Impact | Better Approach |
|---------|-------------|-----------------|
| Skill requires specific invocation syntax that a non-technical user would not guess | Editor cannot use the skill without reading source code | Write description with natural trigger phrases: "newsletter briefing," "tech news summary," "TLDR writeup" |
| Output requires significant reformatting before it is usable | Editor spends as long editing as they would writing from scratch | Match TLDR's exact format (headline, summary, bullets, TLDR line) so output is ready-to-edit, not ready-to-rewrite |
| No guidance on how to refine or iterate on output | User gets one shot and no way to improve it | Include instructions for iterative refinement: "To adjust tone, ask Claude to make it more [casual/technical]. To add sources, provide URLs." |
| Skill assumes user understands Claude Code | Non-technical teammate cannot invoke the skill | README should include exact invocation examples and expected output format |

## "Looks Done But Isn't" Checklist

- [ ] **SKILL.md frontmatter:** Often missing trigger conditions in description — verify description says BOTH what it does AND when to use it
- [ ] **Example output:** Often contains hallucinated sources — verify every URL resolves and every fact is checkable
- [ ] **Composability claim:** Often just file separation, not true independence — verify each primitive works in isolation
- [ ] **README:** Often describes what was built but not why it matters to TLDR — verify it connects architecture decisions to the job posting
- [ ] **TLDR voice:** Often reads as generic AI summary, not TLDR style — verify against a real TLDR newsletter issue side-by-side
- [ ] **Sub-skill references:** Often use nested references (A -> B -> C) — verify all references are one level deep from SKILL.md
- [ ] **Name field:** Often contains uppercase or underscores — verify lowercase-and-hyphens-only format
- [ ] **File paths:** Often contain Windows backslashes — verify all paths use forward slashes
- [ ] **Git repo cleanliness:** Often contains `.env`, `node_modules`, or IDE files — verify `.gitignore` is correct and no sensitive files are tracked

## Recovery Strategies

| Pitfall | Recovery Cost | Recovery Steps |
|---------|---------------|----------------|
| Monolithic SKILL.md (no composability) | MEDIUM | Extract sections into separate primitive files; define input/output contracts; test each in isolation |
| Bad frontmatter (skill does not trigger) | LOW | Rewrite description in third person with trigger conditions; validate name format; test with natural language requests |
| Weak example output | LOW | Re-run skill, hand-edit output, verify sources, compare against real TLDR issue |
| Portfolio misalignment (no TLDR connection) | MEDIUM | Rewrite README to map each design decision to a TLDR need; add "how this connects to TLDR's workflow" section |
| Verbose SKILL.md (context bloat) | LOW | Move reference material to separate files; apply "does Claude need this?" test to every paragraph; cut aggressively |
| Hallucinated content in examples | LOW | Fact-check every claim; replace unverifiable sources with real ones; re-run with web search enabled |

## Pitfall-to-Phase Mapping

| Pitfall | Prevention Phase | Verification |
|---------|------------------|--------------|
| Overexplaining (context bloat) | Phase 1: Architecture | SKILL.md under 500 lines; each paragraph passes "does Claude need this?" test |
| Fake composability | Phase 1: Architecture | Each primitive can be invoked and produces useful output independently |
| Wrong frontmatter | Phase 2: Implementation | Skill triggers on natural language like "write me a newsletter briefing about AI agents" |
| Weak example output | Phase 3: Example & Polish | Side-by-side comparison with real TLDR issue passes editorial sniff test |
| Portfolio misalignment | Phase 4: README & Documentation | README explicitly maps 3+ design decisions to TLDR job posting requirements |
| Non-technical user exclusion | Phase 2: Implementation + Phase 4: Docs | A non-engineer can read the README and understand how to invoke and use the skill |
| Credential exposure | Phase 1: Architecture | `.gitignore` includes `.env`; `git log` shows no committed secrets |
| Windows path references | Phase 2: Implementation | All file paths in SKILL.md and sub-skills use forward slashes |

## Sources

- [Skill authoring best practices — Anthropic official docs](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) — HIGH confidence
- [Extend Claude with skills — Claude Code official docs](https://code.claude.com/docs/en/skills) — HIGH confidence
- [Claude Skills Architecture Decoded — Medium/AI Monks](https://medium.com/aimonks/claude-skills-architecture-decoded-from-prompt-engineering-to-context-engineering-a6625ddaf53c) — MEDIUM confidence
- [Claude Code Skills Best Practices — Geeky Gadgets](https://www.geeky-gadgets.com/claude-code-skills-best-practices/) — MEDIUM confidence
- [10 Common Claude Code Mistakes — ClaudeWorld](https://claude-world.com/articles/common-beginner-mistakes/) — MEDIUM confidence
- [Developer Portfolio Mistakes — DEV Community](https://dev.to/matthewhou/ive-reviewed-200-developer-portfolios-90-make-the-same-4-mistakes-16kd) — MEDIUM confidence
- [TLDR AI Newsletter Format — Oreate AI](https://www.oreateai.com/blog/tldr-ai-newsletter-format/588410713982a1e9b6d938c553c64c54) — MEDIUM confidence

---
*Pitfalls research for: Claude Code SKILL.md / TLDR Newsletter Briefing / Portfolio Demo*
*Researched: 2026-03-13*
