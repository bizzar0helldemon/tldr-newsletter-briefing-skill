# Domain Pitfalls: v2.0 Claude Desktop Adaptation

**Domain:** Adapting a Claude Code SKILL.md newsletter briefing skill for Claude Desktop (claude.ai)
**Researched:** 2026-03-14
**Confidence:** MEDIUM-HIGH (Desktop Skills system is relatively new; core platform behaviors verified via official docs, tool-level behaviors in Desktop sandbox need empirical validation)

## Critical Pitfalls

Mistakes that would make the Desktop version non-functional or actively harm the portfolio submission.

### Pitfall 1: Using Claude Projects Instead of Skills Upload

**What goes wrong:**
The builder creates a Claude Project with project instructions and knowledge files, uploading the primitives as project knowledge documents. This requires rewriting SKILL.md as project instructions (no frontmatter support), loses the `allowed-tools` declaration, and subjects the primitives to RAG retrieval (Claude may not load all files for every conversation). The pipeline breaks because Claude sees Step 3 but not Step 1.

**Why it happens:**
Claude Projects were the original way to give Claude persistent context in the web UI. They are well-documented and frequently recommended. The newer Skills system (Customize > Skills, ZIP upload) is less known. The builder defaults to the familiar approach.

**Consequences:**
- Orchestration logic must be rewritten as plain-text project instructions
- Primitives may not all load into context (RAG retrieval is selective)
- No `allowed-tools` pre-approval -- tool use depends on Claude's judgment
- Maintenance fork: different orchestrator for each surface destroys the composability proof
- Portfolio piece fails to demonstrate that the same skill works across surfaces

**Prevention:**
- Use the Skills system (Customize > Skills > Upload ZIP). It accepts the same SKILL.md with YAML frontmatter.
- The existing SKILL.md + skills/ directory structure maps directly to the ZIP format
- Test by uploading to claude.ai, not by creating a Project

**Detection:**
- Any reference to "project instructions" or "project knowledge" in the Desktop adaptation
- Different orchestrator file for Desktop vs CLI
- Primitives uploaded as project knowledge documents instead of packaged in a skill ZIP

### Pitfall 2: Web Search Degradation on Free/Disabled Plans

**What goes wrong:**
The research primitive depends on web search to find current news. Claude Desktop has web search available for paid users, but if the user is on a free plan or has web search disabled, the entire research phase fails silently. Claude generates plausible-sounding "recent developments" from training data. The briefing looks legitimate but contains fabricated or outdated items.

**Why it happens:**
In Claude Code, `allowed-tools: WebSearch` guarantees web search is available and pre-approved. In Desktop, web search depends on the user's plan and settings. There is no way for the skill to enforce web search availability.

**Consequences:**
- Research output may be fabricated from training data
- A non-technical user cannot distinguish real search results from hallucinated content
- The briefing -- supposed to demonstrate real-world utility -- ships with unreliable data
- Trust in the skill erodes when URLs return 404 or items describe non-existent events

**Prevention:**
- Add explicit instruction in SKILL.md: "You MUST use web search for every research request. If web search is unavailable, tell the user rather than generating items from memory."
- Document the requirement: "Requires Claude Pro plan or higher with web search enabled"
- Include a verification step: "Confirm each item has a real, accessible URL"
- Put the requirement in the setup guide, README, and the skill description itself

**Detection:**
- Research items with no URLs or with training-data-era dates
- No mention of web search requirement in user-facing documentation
- Testing only on a paid plan without verifying the failure mode on free plans

### Pitfall 3: WebFetch Tool Unavailable in Desktop Sandbox

**What goes wrong:**
The research primitive uses `WebFetch` (a Claude Code tool) in two places: ingesting user-provided URLs (Step 2) and enriching thin search candidates (Step 4). In Desktop's skill sandbox, `WebFetch` may not exist as a named tool. The research primitive's instructions reference it explicitly, causing Claude to either error or skip URL ingestion entirely.

**Why it happens:**
`WebFetch` is documented as a Claude Code tool. Desktop's web browsing capability covers similar ground (Claude can read web pages), but the tool name and invocation pattern may differ. The skill's instructions hardcode the tool name.

**Consequences:**
- User-provided URLs are ignored (Step 2 fails)
- Search candidates with thin snippets are not enriched (Step 4 skips)
- Research quality degrades, particularly for user-provided content
- The URL ingestion feature -- a differentiator -- stops working

**Prevention:**
- Test WebFetch availability in Desktop during Phase 1 validation
- If unavailable, reword research.md instructions: "Read this URL and extract..." instead of "Call WebFetch with this URL and the following prompt..."
- The underlying capability (reading web pages) exists in Desktop; only the tool name may differ
- Consider making the language tool-agnostic: "Fetch the content from this URL" lets Claude use whatever mechanism is available

**Detection:**
- Explicit `WebFetch` tool references in primitives uploaded to Desktop
- Testing only in Claude Code where WebFetch works
- User-provided URL feature not tested in Desktop

## Moderate Pitfalls

### Pitfall 4: ZIP Structure Wrong (Loose Files at Root)

**What goes wrong:**
The builder ZIPs the files directly instead of ZIPping the folder containing them. The ZIP contains `SKILL.md` at root instead of `newsletter-briefing/SKILL.md`. Desktop's skill parser expects a single folder at the ZIP root containing SKILL.md. Wrong structure = skill upload fails or skill does not activate.

**Prevention:**
- The ZIP must contain one folder with SKILL.md inside it:
  ```
  newsletter-briefing.zip
    newsletter-briefing/
      SKILL.md
      skills/
        research.md
        ...
  ```
- NOT: `newsletter-briefing.zip > SKILL.md` (no wrapping folder)
- Include exact packaging command in SETUP_GUIDE.md
- Test the ZIP by uploading to claude.ai before documenting

**Detection:**
- ZIP file that extracts to loose files instead of a single folder
- Skill upload succeeds but skill never activates

### Pitfall 5: Output Renders as Wall of Text in Chat

**What goes wrong:**
The format primitive produces a complete BriefingDocument (~2000 words, structured markdown). In CLI, this writes to a file the user reads at leisure. In Desktop chat, it appears as an overwhelming wall of formatted text scrolling for many screens. The non-technical user sees a flood instead of a document.

**Prevention:**
- Instruct Claude to present the briefing as an Artifact (separate panel, document-like view)
- Artifacts are visually distinct from conversation text -- they appear as a standalone document panel
- Add a brief conversational summary before the Artifact: "Here is your briefing on [topic] -- [N] items across [M] categories."
- The Artifact is copyable and downloadable -- exactly what an editor needs

**Detection:**
- Output format identical between CLI and Desktop with no Artifact instruction
- No conversational summary preceding the full output
- Testing in CLI only and assuming Desktop renders the same way

### Pitfall 6: Non-Technical User Does Not Know What to Say

**What goes wrong:**
A TLDR editor opens claude.ai, does not see the skill listed anywhere obvious, and types a vague message. Claude responds generically because the message did not match the skill description closely enough. The editor thinks the skill is broken.

**Prevention:**
- The skill's `description` field must cover natural phrasings: "newsletter briefing," "tech roundup," "summarize recent news," "what's happening in [topic]"
- Include the skill name and a hint in the setup guide: "Try saying: Create a briefing about AI agents"
- Desktop shows available skills in Settings > Skills -- but users rarely look there mid-conversation
- Consider adding "Accepts a topic like 'AI agents' or 'cloud infrastructure'" to the description (within 200-char limit)

**Detection:**
- Description tested with only one phrasing
- No example prompts in setup guide
- Auto-invocation not tested with varied non-technical phrasings

### Pitfall 7: Claiming Desktop Support Without Proving It

**What goes wrong:**
README says "Works in Claude Desktop." The repo contains no evidence: no Desktop setup guide, no Desktop-generated example, no screenshots. The hiring manager evaluates execution, not claims. They try to set it up, hit a pitfall, and the demo fails.

**Prevention:**
- Generate example output from an actual Desktop session
- Write a setup guide that a non-technical person could follow
- Include "Verified on Claude Pro, March 2026" statement
- The setup guide itself is a portfolio signal: it demonstrates you build for non-technical users

**Detection:**
- README claims Desktop support with no Desktop-specific documentation
- No example output attributed to a Desktop session
- Setup instructions that assume technical knowledge

## Minor Pitfalls

### Pitfall 8: Over-Engineering the Adaptation

**What goes wrong:**
The adaptation becomes larger than the original skill. New directories, new files, conditional logic, environment detection, dual rendering paths. The portfolio piece loses its "clean and composable" quality.

**Prevention:**
- The adaptation should be small: ZIP packaging, one output instruction change, setup guide, example
- If you are writing more new content than the original skill contains, scope is wrong
- The hiring manager sees: same skill, two surfaces, minimal changes. That IS the proof.

### Pitfall 9: Including Non-Skill Files in the ZIP

**What goes wrong:**
The builder ZIPs the entire project directory including README.md, DESIGN.md, .planning/, .claude/, examples/, .git/. The skill package becomes bloated. Claude may reference non-skill files (like README's "About" section) during execution, producing confused output.

**Prevention:**
- ZIP contains ONLY: SKILL.md + skills/ directory (4 primitive files)
- No README, DESIGN.md, CLAUDE.md, .planning/, output/, examples/, .git/
- Document the exact file list in SETUP_GUIDE.md

### Pitfall 10: Code Execution Not Enabled

**What goes wrong:**
Skills require code execution to be enabled in Settings > Capabilities. A non-technical user uploads the skill but never enables code execution. The skill appears in their skill list but never activates. They think the skill is broken.

**Prevention:**
- Setup guide Step 1: "Enable code execution in Settings > Capabilities"
- This is a prerequisite, not an optional step

## Pre-Submission Checklist

- [ ] Skill uploaded to claude.ai via Customize > Skills (not as a Project)
- [ ] ZIP has correct structure (folder at root containing SKILL.md)
- [ ] Code execution enabled in Settings > Capabilities
- [ ] Web search enabled in Settings
- [ ] Full pipeline runs in Desktop: research with web search, summarize, format
- [ ] Output appears as Artifact (not inline wall of text)
- [ ] Skill activates with natural language ("Create a briefing about AI agents")
- [ ] Skill activates with varied phrasings ("What's happening in cloud infrastructure?")
- [ ] User-provided URL feature tested in Desktop (if WebFetch works)
- [ ] Example output generated from actual Desktop session
- [ ] Setup guide tested from scratch (fresh browser, no prior setup)
- [ ] README documents Desktop usage alongside CLI usage
- [ ] Web search requirement stated in README, setup guide, and skill description
- [ ] No non-skill files in the ZIP package

## Pitfall-to-Phase Mapping

| Phase | Pitfalls to Address | Key Action |
|-------|--------------------|------------|
| Phase 1: Validation | P1 (wrong approach), P2 (web search), P3 (WebFetch), P4 (ZIP structure), P10 (code execution) | Upload existing skill to claude.ai. Verify end-to-end. Identify tool gaps. |
| Phase 2: Output Adaptation | P5 (wall of text), P8 (over-engineering), P9 (ZIP contents) | Add Artifact output instruction. Keep changes minimal. Define ZIP contents. |
| Phase 3: Non-Technical UX | P6 (user does not know what to say) | Tune description. Write setup guide. Test varied phrasings. |
| Phase 4: Documentation | P7 (unproven claims) | Generate Desktop example. Update README. Verify all checklist items. |

## Sources

- [How to create custom Skills - Claude Help Center](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) -- ZIP structure, upload process, code execution requirement
- [Use Skills in Claude - Claude Help Center](https://support.claude.com/en/articles/12512180-use-skills-in-claude) -- Platform support, auto-invocation, skill activation
- [Extend Claude with skills - Claude Code Docs](https://code.claude.com/docs/en/skills) -- SKILL.md specification, allowed-tools, sub-file references
- [Enabling and using web search - Claude Help Center](https://support.claude.com/en/articles/10684626-enabling-and-using-web-search) -- Plan availability
- [What are artifacts? - Claude Help Center](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them) -- Artifact output capabilities

---
*Pitfalls research for v2.0 milestone: Claude Desktop Adaptation*
*Researched: 2026-03-14*
