# Feature Landscape: v2.0 Claude Desktop Adaptation

**Domain:** Claude Desktop skill adaptation for newsletter briefing -- v2.0 milestone
**Researched:** 2026-03-14
**Confidence:** HIGH -- grounded in official Anthropic Skills documentation, existing codebase analysis, and verified Desktop capabilities.

## Scope

Features needed to make the existing newsletter briefing skill work in Claude Desktop (claude.ai web UI) for non-technical TLDR teammates. The v1.0-v1.1 features are already built and working in Claude Code.

## Table Stakes

Features without which the Desktop adaptation has no reason to exist.

| Feature | Why Expected | Complexity | Notes |
|---------|--------------|------------|-------|
| ZIP-packaged skill for Desktop upload | Claude.ai accepts custom Skills as ZIP with SKILL.md at root. Without this, there is no Desktop version. | LOW | Existing SKILL.md + skills/ directory maps directly to ZIP structure. No content changes -- just packaging. |
| Artifact-based output | Desktop users cannot write to filesystem. Output must render as a viewable, copyable Artifact. | LOW | One instruction change in SKILL.md's output section. BriefingDocument markdown renders natively as an Artifact. |
| Description tuned for non-technical invocation | Desktop auto-invokes skills by matching user messages to the description field. Non-technical users say "create a briefing about AI" not "/newsletter-briefing". | LOW | Current 194-char description already covers key trigger phrases. May need minor refinement after testing. |
| Web search prerequisite documented | The research primitive requires web search. Free-tier users will not have it, causing silent degradation to hallucinated output. | LOW | Documentation only. Add clear requirement: "Pro plan or higher with web search enabled." |
| Code execution enabled | Skills require code execution to be enabled in Settings > Capabilities. | LOW | Documentation only. Setup guide must include this step. |

## Differentiators

Features that elevate the portfolio piece from "it works in Desktop too" to "this was designed for dual-surface delivery."

| Feature | Value Proposition | Complexity | Notes |
|---------|-------------------|------------|-------|
| Single skill, dual surface | Same SKILL.md + same primitives serve both CLI and Desktop. No fork, no rewrite. This is the strongest composability proof in the portfolio. | LOW | Already achieved by the Agent Skills standard. The skill works in both surfaces by design. The work is documenting and demonstrating this, not building it. |
| Conditional output routing | Skill detects environment and routes output: filesystem for CLI, Artifact for Desktop. Users get the right experience without configuring anything. | MEDIUM | Add conditional logic to SKILL.md output section. Test in both environments. The primitives remain unchanged -- routing is orchestrator-level. |
| Non-technical setup guide | Step-by-step Desktop installation guide targeting TLDR editors who have Claude Pro but have never uploaded a skill. | LOW | Pure documentation. High portfolio signal: shows empathy for the end user. Includes ZIP download, upload steps, settings to enable, test prompt. |
| Desktop conversation example | Example output from an actual Desktop session showing the user experience end-to-end. | LOW | Generated during validation. Proves the skill works without requiring the reviewer to install it. |
| Shareable Artifact output | Desktop Artifacts are publishable with shareable links. A briefing can be shared with colleagues who do not have Claude accounts. | LOW | Built into Artifacts by default. The skill just needs to present output as an Artifact. The sharing capability is free. |

## Anti-Features

Features to explicitly NOT build for v2.0.

| Anti-Feature | Why It Seems Logical | Why Avoid | What to Do Instead |
|--------------|---------------------|-----------|-------------------|
| Separate Desktop orchestrator | "Desktop needs different instructions" | It does not. Same SKILL.md works via Skills upload. Forking creates maintenance burden and destroys the composability proof. | One SKILL.md, packaged differently for each surface. |
| Claude Project version | "Projects are how non-technical users access Claude" | Projects use a different knowledge model (RAG retrieval). Skills via ZIP is the correct Desktop mechanism for structured pipelines. | Use Skills upload, not Projects. |
| MCP server integration | "Connect to TLDR's real systems" | Scope creep. v2.0 is about Desktop UX, not system integration. MCP requires infrastructure the reviewer cannot test. | Document MCP as a future extension in DESIGN.md. |
| User preference persistence | "Remember the user's preferred topics" | Skills do not persist state between invocations. Custom persistence adds complexity for unreliable behavior. | Each invocation is self-contained. User specifies topic each time. |
| Multi-step approval workflow | "Show research first, let user approve" | Over-engineering for the target user. Non-technical editors want to type a topic and get a briefing. | End-to-end pipeline by default. User can naturally ask for intermediate results if desired. |
| Automatic publishing | "Generate and post to Substack/Mailchimp" | No API access from Skills. Would require API keys in the package -- a security anti-pattern. | Output a copy-ready Artifact. Editor reviews, then publishes through their normal workflow. |

## Feature Dependencies

```
[Existing v1.1 skill -- all primitives working]
    |
    v
[ZIP Packaging] -- package existing files for Desktop upload
    |
    v
[Desktop Validation] -- upload and test end-to-end
    |
    +--> [Output Adaptation] -- Artifact output + conditional routing
    |        |
    |        +--> [Desktop Example] -- capture real Desktop output
    |
    +--> [Description Tuning] -- test natural language invocation
    |
    +--> [Setup Guide] -- documentation for non-technical users
```

### Critical Path

```
ZIP packaging --> Desktop validation --> Output adaptation --> Documentation
```

Everything depends on validation confirming the skill works in Desktop.

## MVP Recommendation

### Must ship (milestone is empty without these):

1. **ZIP package** -- The existing skill, correctly packaged for Desktop upload
2. **Artifact output** -- Briefing presented as a Desktop Artifact
3. **Web search requirement documented** -- Clear prerequisite for users
4. **Setup guide** -- Non-technical user can install from scratch

### Should ship (high value, low effort):

5. **Desktop conversation example** -- Shows the experience without requiring installation
6. **README Desktop section** -- Parallel to existing CLI Quick Start
7. **DESIGN.md dual-surface note** -- Documents the architectural achievement

### Defer:

- **Conditional output routing** -- Nice but not essential if Artifact output works well. CLI users already have a working flow.
- **Description optimization** -- Only needed if auto-invocation testing reveals problems.

## Feature Prioritization Matrix

| Feature | User Impact | Portfolio Signal | Effort | Priority |
|---------|------------|-----------------|--------|----------|
| ZIP package | Critical | Medium | Low | P0 |
| Artifact output | Critical | High | Low | P0 |
| Web search prereq documented | High | Low | Low | P0 |
| Setup guide | High | Very High | Low | P0 |
| Desktop example | Medium | High | Low | P1 |
| README Desktop section | Medium | Medium | Low | P1 |
| DESIGN.md update | Low | High | Low | P1 |
| Conditional output routing | Medium | Very High | Medium | P2 |

## Sources

- [How to create custom Skills - Claude Help Center](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) -- ZIP structure, upload process
- [Use Skills in Claude - Claude Help Center](https://support.claude.com/en/articles/12512180-use-skills-in-claude) -- Platform support, auto-invocation
- [Extend Claude with skills - Claude Code Docs](https://code.claude.com/docs/en/skills) -- SKILL.md specification, sub-file references
- [What are artifacts? - Claude Help Center](https://support.claude.com/en/articles/9487310-what-are-artifacts-and-how-do-i-use-them) -- Artifact capabilities
- Direct analysis of existing codebase

---
*Feature research for v2.0 milestone: Claude Desktop Adaptation*
*Researched: 2026-03-14*
