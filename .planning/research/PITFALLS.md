# Domain Pitfalls: v1.1 Feature Additions

**Domain:** Adding architectural documentation, data contracts, cross-domain reuse demos, and research enhancements to an existing Claude Code skill portfolio piece
**Researched:** 2026-03-13
**Confidence:** HIGH (grounded in current project state + verified patterns from ADR literature and portfolio evaluation practices)

---

## Critical Pitfalls

Mistakes that would actively harm the portfolio submission -- worse than not adding the feature at all.

### Pitfall 1: DESIGN.md That Reads Like a Textbook Instead of a Decision Log

**What goes wrong:**
The DESIGN.md becomes an academic essay on composability, design patterns, or software architecture theory. It explains *what composability is* rather than *why these specific primitives are shaped this way*. The hiring manager -- who leads architecture daily -- reads it and sees a student explaining concepts back to a professor, not a peer making and defending decisions.

**Why it happens:**
The builder conflates "demonstrate architectural thinking" with "explain architecture concepts." DESIGN.md gets treated as an opportunity to show knowledge breadth rather than decision-making judgment. ADR best practices explicitly warn against this: "An ADR should be concise and focused; it's not meant to be a full-blown solution design" and "Avoid making decision records design guides."

**Consequences:**
- Hiring manager reads 2 paragraphs, recognizes textbook patterns, stops reading
- Document signals the builder has *studied* architecture but not *practiced* it
- Actively undermines the credibility the working skill already established
- Adds file count without adding insight -- looks like padding

**Prevention:**
- Every section must answer "what did I decide and why" -- not "what does this concept mean"
- Use the format: Decision -> Context -> Alternatives Considered -> Why This One
- Reference the actual project: "Research outputs a flat list, not nested objects, because the summarize primitive needs to iterate without traversal logic"
- Keep it under 150 lines. If it is longer, it is explaining concepts, not decisions.
- Read it aloud: does it sound like explaining to a colleague, or lecturing to a class?

**Detection:**
- Paragraphs that start with "Composability is..." or "In software architecture..."
- Sections that would apply to any project, not specifically this one
- No references to actual file names, data shapes, or concrete tradeoffs in the project
- Document exceeds 200 lines

**Phase to address:** Phase 1 -- DESIGN.md should be written first and kept lean. Easier to add specifics later than to cut theory.

---

### Pitfall 2: Data Contracts That Make Primitives Rigid Instead of Clear

**What goes wrong:**
Formalizing data contracts between research -> summarize -> format introduces rigid type specifications that make the primitives *less* composable, not more. The contracts become coupling points -- changing the research output format means updating three files instead of one. For a markdown-based Claude Skill (not compiled code), strict schemas add ceremony without enforcement.

**Why it happens:**
The builder imports patterns from typed API development (OpenAPI specs, TypeScript interfaces, JSON Schema) into a system that has no type checker, compiler, or runtime validation. In a Claude Skill, "data contracts" are natural-language descriptions that Claude interprets -- adding formalism beyond what Claude needs is theater, not engineering.

**Consequences:**
- Contracts create the illusion of type safety in a system with no type enforcement
- Changing one primitive's output requires updating contract docs in multiple files
- The contracts look impressive but actively contradict the "composable" claim if they tightly specify shapes between specific primitives
- A hiring manager who builds real systems will recognize the pattern: documentation that would break if the code changed, meaning it will be wrong within a week

**Prevention:**
- Contracts should describe *what a primitive needs* (input) and *what it produces* (output) -- independently, not as pairings between specific primitives
- Use the format already in the project: the input/output tables in research.md, summarize.md, and format.md are already data contracts. v1.1 should *refine* these, not add a separate spec layer
- Each primitive's contract should make sense standalone -- "I accept a list of items with title, summary, and key_facts" not "I accept the output of research.md"
- Test: can you describe what format.md accepts without naming summarize.md? If not, the contract is coupling, not clarity

**Detection:**
- A separate `contracts/` directory or `DATA_CONTRACTS.md` file that duplicates what is already in each primitive's input/output tables
- Contract fields that exactly mirror one specific primitive's output (tight coupling disguised as documentation)
- Contracts that reference other primitives by name: "accepts output of research.md"
- Adding types or schemas that Claude cannot validate at runtime

**Phase to address:** Phase 2 -- refine existing input/output tables in each primitive file rather than creating new contract documents.

---

### Pitfall 3: Cross-Domain Reuse Examples That Feel Forced and Hypothetical

**What goes wrong:**
The reuse demos read as "imagine if you used this for..." rather than demonstrating genuine reusability. The builder lists potential applications (sponsor research, Slack digests, meeting notes) but the primitives' actual interfaces make those applications impossible or awkward without modification. The README already has a "Beyond Newsletters" section -- if v1.1 just expands that prose without proving anything works, it is worse than the v1.0 version.

**Why it happens:**
True cross-domain reuse requires primitives with genuinely generic interfaces. The current primitives have newsletter-specific assumptions baked in: research.md searches for "news," summarize.md produces "TLDR lines," format.md creates "briefing" headers. Claiming reuse without addressing these specifics is hand-waving, and a technical hiring manager will catch it.

**Consequences:**
- Claims of reusability that the code contradicts destroy credibility
- "Imagine if" examples signal the builder is a theorist, not a practitioner
- Adding more hypothetical use cases when the README already has them looks like the builder ran out of real improvements
- Hiring manager mentally tests: "Could I actually use summarize.md for Slack digests?" If the answer is no (because it hardcodes TLDR formatting), trust drops

**Prevention:**
- Pick ONE cross-domain example and make it actually work, end-to-end
- The example must use an existing primitive *without modification* -- that proves composability
- Best candidate: the summarize primitive on non-newsletter input (e.g., a list of meeting action items -> TLDR-style summary). This works because summarize.md's core capability (structured summarization with bullets) is genuinely reusable
- Worst candidate: the research primitive for "competitive analysis" -- it is hardcoded for web search news patterns and would need significant changes
- Show the example output, not just describe it. An `examples/` directory entry proves more than a paragraph of prose

**Detection:**
- Reuse examples that say "could be used for" without showing it working
- More than 2 cross-domain examples (breadth over depth -- quantity signals padding)
- Examples that require adding parameters or changing prompt text in the primitive (that is modification, not reuse)
- All examples target TLDR-specific workflows (sponsor research, newsletter verticals) rather than genuinely different domains

**Phase to address:** Phase 3 -- after contracts are refined and dedup is enhanced, pick one example and execute it.

---

## Moderate Pitfalls

Mistakes that reduce quality or add unnecessary complexity without catastrophic impact.

### Pitfall 4: Deduplication Enhancement That Over-Engineers a 5-Line Problem

**What goes wrong:**
The research primitive already has deduplication in Step 5 (lines 119-135). Enhancement means adding fuzzy matching, cosine similarity, NLP-based comparison, or other algorithmic complexity to what is fundamentally "are these two search results about the same news story?" In a Claude Skill, Claude *already understands* semantic similarity -- the dedup instruction just needs to tell Claude what to do, not how to compute similarity.

**Why it happens:**
The builder treats dedup as a traditional engineering problem (implement an algorithm) rather than a prompt engineering problem (instruct Claude to recognize duplicates). In compiled code, you need a similarity function. In a Claude Skill, you have a language model that inherently understands when two articles cover the same story.

**Prevention:**
- The current Step 5 is already well-written. Enhancement should focus on edge cases: what about stories that share a common root but have different angles? What about updates to the same story across days?
- Add decision criteria, not algorithms: "If two items cover the same underlying announcement but from different angles (e.g., technical deep-dive vs. business impact), keep both and assign different categories"
- Keep dedup instructions under 20 lines in the primitive. If they are longer, you are over-specifying what Claude naturally does

**Detection:**
- Dedup section exceeds 30 lines (was ~15 lines in v1.0)
- Instructions reference algorithms, scoring functions, or thresholds
- Adding a separate dedup primitive file (overkill for a step within research)

**Phase to address:** Phase 2 -- refine the existing Step 5 in research.md with better edge case handling.

---

### Pitfall 5: Multi-Query Search That Bloats Research Without Improving Output

**What goes wrong:**
Adding more search queries (4-5 instead of 3) or more sophisticated query construction increases latency and candidate volume without proportionally improving the final 5-8 items. The research primitive already constructs 3 well-targeted queries. More queries mean more triage, more dedup, and longer execution time -- all for marginal coverage improvement.

**Why it happens:**
"More search = better results" is an intuitive but wrong assumption for this use case. The bottleneck is not query coverage -- it is triage quality and dedup. Adding a 4th query that overlaps with the first three just adds more duplicates to filter.

**Prevention:**
- Enhancement should improve query *quality*, not query *quantity*
- Better approach: make queries adaptive to the topic. Technical topics (e.g., "Rust ecosystem") benefit from different query patterns than business topics (e.g., "fintech funding")
- Add one query slot that targets primary sources: `"{topic} official blog announcement {current_year}"` -- this finds announcements that secondary coverage often parrots
- Cap at 4 queries maximum. Document why: diminishing returns beyond 3-4 queries for a 5-8 item briefing

**Detection:**
- More than 4 search queries in the research primitive
- Queries that overlap significantly with existing ones (e.g., both searching for "latest news" and "recent developments")
- Research primitive growing beyond 160 lines (currently 140)

**Phase to address:** Phase 2 -- modify query construction in research.md Step 1.

---

### Pitfall 6: Adding Files Without Adding Value -- The "More Files = More Professional" Trap

**What goes wrong:**
v1.1 adds DESIGN.md, potentially a contracts spec, cross-domain example files, and updated primitives. The project goes from 8 meaningful files to 12+ files, some of which contain overlapping information. A hiring manager who opens the repo sees file sprawl and wonders if the builder confused quantity with quality.

**Why it happens:**
Each v1.1 feature feels like it needs its own file. DESIGN.md is a file. Cross-domain examples need files. Updated contracts could be a file. The builder adds each one without asking: "Does this information belong in an existing file?"

**Prevention:**
- DESIGN.md: yes, new file (architectural documentation deserves its own place)
- Data contracts: NO new file -- refine existing input/output tables in each primitive's .md file
- Cross-domain example: ONE new file in `examples/`, not a new directory
- Dedup and multi-query: modifications to existing research.md, not new files
- Target: v1.1 adds exactly 2 new files (DESIGN.md + one example). Everything else is refinement of existing files.

**Detection:**
- More than 2 new files added in v1.1
- Any new file whose content could have been a section in an existing file
- A `contracts/` or `docs/` directory appearing

**Phase to address:** Phase 1 -- decide file plan before writing content.

---

### Pitfall 7: Editing the Working Skill Into a Broken State

**What goes wrong:**
Refining research.md's dedup logic, query construction, or input/output contracts introduces regressions. The skill worked in v1.0. After v1.1 edits, the research primitive's output format no longer matches what summarize.md expects, or new query patterns produce worse results than the originals.

**Why it happens:**
The primitives are markdown files, not code with tests. There is no CI to catch regressions. The builder edits research.md, assumes the pipeline still works, and does not re-run the full skill before shipping.

**Prevention:**
- After every edit to a primitive, run the full pipeline: SKILL.md -> research -> summarize -> format -> output
- Compare v1.1 output against the existing `examples/ai-agents-briefing.md` -- is it the same quality or better?
- If modifying input/output tables, check the *consuming* primitive's input table matches
- Keep the v1.0 example as a quality baseline. If v1.1 output is worse, revert

**Detection:**
- No new example output generated after v1.1 changes
- The existing example was not regenerated to verify the pipeline still works
- Input/output tables across primitives have mismatched field names or types

**Phase to address:** Phase 4 (final) -- full pipeline verification as the last step before submission.

---

## Minor Pitfalls

### Pitfall 8: DESIGN.md Placement Confusion

**What goes wrong:**
DESIGN.md gets placed in `.planning/`, `docs/`, or a subdirectory instead of the project root. The hiring manager opens the repo, sees README.md and SKILL.md at the root, and never finds the architectural documentation that v1.1 was built to showcase.

**Prevention:**
- DESIGN.md goes in the project root, alongside README.md and SKILL.md
- It should be linked from README.md: "For architectural decisions, see [DESIGN.md](DESIGN.md)"
- The README's architecture section should be a brief overview that points to DESIGN.md for depth

---

### Pitfall 9: Inconsistent Voice Between v1.0 and v1.1 Content

**What goes wrong:**
New documentation (DESIGN.md, updated README sections, cross-domain examples) uses a different writing tone than the v1.0 files. The project reads like it was written by two different people -- because it was written at two different times.

**Prevention:**
- Before writing v1.1 content, re-read README.md and SKILL.md to internalize the existing voice
- The project's voice is: direct, concise, confident, no hedging. Not academic, not casual
- Run a consistency pass across all files after v1.1 additions are complete

---

### Pitfall 10: Describing TLDR Integration Points That Reveal Ignorance

**What goes wrong:**
Cross-domain examples or DESIGN.md reference TLDR's internal tools (Sponsy, HubSpot, Google Drive) in ways that betray the builder does not actually know how those tools work at TLDR. Speculative integration descriptions are worse than none -- they show the builder is guessing rather than thinking.

**Prevention:**
- Reference integration *patterns*, not specific tool configurations: "The research primitive's structured output could feed any system that accepts title/URL/summary records"
- Do not describe Sponsy's API or HubSpot's data model unless you have verified them
- Frame integration as interface design: "Here is the contract. Any tool that speaks this contract can connect."

---

## Phase-Specific Warnings

| Phase Topic | Likely Pitfall | Mitigation |
|-------------|---------------|------------|
| DESIGN.md creation | Textbook architecture essay (Pitfall 1) | Decision log format, under 150 lines, references actual project files |
| Data contract refinement | Separate contract spec that duplicates primitive files (Pitfall 2) | Improve existing input/output tables in-place, no new contract files |
| Cross-domain reuse demo | Hypothetical "imagine if" examples (Pitfall 3) | One working example with actual output, not prose descriptions |
| Dedup enhancement | Algorithmic over-engineering (Pitfall 4) | Refine Claude's instructions for edge cases, not similarity scoring |
| Multi-query search | Query quantity over quality (Pitfall 5) | Add one primary-source query, improve existing query patterns |
| File organization | File sprawl (Pitfall 6) | Exactly 2 new files: DESIGN.md + one cross-domain example |
| Pipeline integrity | Breaking working skill (Pitfall 7) | Re-run full pipeline after every primitive edit |
| Overall polish | Inconsistent voice (Pitfall 9) | Consistency pass across all files as final step |

## Integration Risk Matrix

| What Changes | What Could Break | Verification |
|-------------|-----------------|--------------|
| research.md output fields | summarize.md input expectations | Field names match across both files' tables |
| research.md query count | Execution time, result volume | Full pipeline produces 5-8 items in reasonable time |
| research.md dedup logic | Item count dropping too low | Pipeline still produces minimum 5 items |
| README.md additions | Readability, length, first-impression quality | README stays under 100 lines; hiring manager can understand architecture in 60 seconds |
| New DESIGN.md | Contradicting what README already says | DESIGN.md deepens README claims, does not repeat or contradict them |
| New example file | Inconsistent quality vs existing example | Side-by-side comparison with ai-agents-briefing.md |

## "Looks Done But Isn't" Checklist for v1.1

- [ ] DESIGN.md references actual file names and data shapes from this project (not generic architecture theory)
- [ ] Data contracts are refinements of existing primitive input/output tables, not a separate spec
- [ ] Cross-domain example has actual output in `examples/`, not just prose in README
- [ ] The cross-domain example uses an existing primitive without modification
- [ ] Dedup enhancement is under 20 lines of instruction in research.md
- [ ] Multi-query adds at most 1 new query pattern, not 2-3
- [ ] Full pipeline still produces quality output after all changes
- [ ] v1.1 adds exactly 2 new files (DESIGN.md + one example), everything else is edits
- [ ] README links to DESIGN.md and the new example
- [ ] Voice is consistent across all files (v1.0 and v1.1 content)
- [ ] No "imagine if" or "could be used for" language without a working demo backing it
- [ ] DESIGN.md is under 150 lines
- [ ] No new directories added (no `contracts/`, `docs/`, `design/`)

## Sources

- [TechTarget: 8 best practices for creating architecture decision records](https://www.techtarget.com/searchapparchitecture/tip/4-best-practices-for-creating-architecture-decision-records) -- ADR pitfalls and anti-patterns
- [AWS Architecture Blog: Master ADRs](https://aws.amazon.com/blogs/architecture/master-architecture-decision-records-adrs-best-practices-for-effective-decision-making/) -- conciseness and focus guidance
- [Architecture-Weekly: Deduplication in Distributed Systems](https://www.architecture-weekly.com/p/deduplication-in-distributed-systems) -- over-engineering dedup
- [8Seneca: Software Engineer Portfolio Guide](https://www.8seneca.com/en/blog/technology/software-engineer-portfolio-guide-what-to-include-and-what-to-avoid) -- portfolio quality over quantity
- [Dan Mall: A Portfolio Hiring Managers Can't Deny](https://medium.com/@danielmall/a-portfolio-hiring-managers-cant-deny-94ad33f794c3) -- targeted portfolio curation
- [LinkedIn (Tim Huff): Portfolio Red Flags When Hiring](https://www.linkedin.com/pulse/portfolio-red-flags-what-i-actually-look-when-hiring-ux-tim-huff-udidc) -- what evaluators actually look for
- [Springer: Cross-Domain Reuse Lessons Learned](https://link.springer.com/chapter/10.1007/978-3-642-38977-1_8) -- genuine vs. forced reuse
- v1.0 PITFALLS.md (this project) -- foundational pitfalls from initial research

---
*Pitfalls research for: TLDR Newsletter Briefing Skill v1.1 Feature Additions*
*Researched: 2026-03-13*
