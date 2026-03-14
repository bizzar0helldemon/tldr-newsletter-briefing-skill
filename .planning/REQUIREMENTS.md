# Requirements: TLDR Newsletter Briefing Skill

**Defined:** 2026-03-14
**Core Value:** Demonstrate composable systems thinking -- small, reusable primitives that combine into powerful capabilities

## v2.0 Requirements

Requirements for Claude Desktop adaptation. Each maps to roadmap phases.

### Packaging

- [ ] **PKG-01**: Existing skill files can be packaged as a ZIP for Claude Desktop upload without content changes
- [ ] **PKG-02**: ZIP package follows correct structure (wrapping folder containing SKILL.md + skills/ directory)
- [ ] **PKG-03**: Uploaded skill activates successfully in Claude Desktop with code execution enabled

### Output

- [ ] **OUT-01**: Briefing output renders as a viewable, copyable, downloadable Artifact in Desktop
- [ ] **OUT-02**: Skill detects execution environment and routes output appropriately (filesystem for CLI, Artifact for Desktop)
- [ ] **OUT-03**: Output format maintains TLDR-authentic structure regardless of delivery surface

### Non-Technical UX

- [ ] **UX-01**: Skill description enables auto-invocation when users type natural language requests (e.g., "create a briefing about AI agents")
- [ ] **UX-02**: Web search prerequisite (Pro+ plan) is documented prominently so users understand requirements before attempting use
- [ ] **UX-03**: Step-by-step setup guide enables a non-technical user to install the skill from scratch without developer assistance
- [ ] **UX-04**: Setup guide covers all prerequisites: code execution enabled, web search enabled, Pro+ plan

### Documentation

- [ ] **DOC-01**: Desktop conversation example demonstrates real end-to-end output from an actual Desktop session
- [ ] **DOC-02**: README includes Desktop section parallel to existing CLI Quick Start
- [ ] **DOC-03**: DESIGN.md updated with dual-surface architecture note documenting the composability achievement

## Future Requirements

Deferred to future release. Tracked but not in current roadmap.

### Integration

- **INT-01**: MCP server integration connecting skill to TLDR's core systems (HubSpot, Google Drive, Slack)
- **INT-02**: Automated publishing pipeline from briefing output to newsletter platform

### Advanced UX

- **AUX-01**: User preference persistence across invocations (preferred topics, audience defaults)
- **AUX-02**: Multi-step approval workflow showing research before full generation

## Out of Scope

| Feature | Reason |
|---------|--------|
| Separate Desktop orchestrator | Destroys composability proof -- same SKILL.md must serve both surfaces |
| Claude Project version | Wrong mechanism -- Projects use RAG retrieval, Skills ZIP is correct for structured pipelines |
| Automatic publishing | No API access from Skills; security anti-pattern to include API keys in package |
| User preference persistence | Skills don't persist state between invocations; adds complexity for unreliable behavior |
| Rate limiting mitigation | Document the limitation, don't attempt to solve it |

## Traceability

Which phases cover which requirements. Updated during roadmap creation.

| Requirement | Phase | Status |
|-------------|-------|--------|
| PKG-01 | Phase 10 | Pending |
| PKG-02 | Phase 10 | Pending |
| PKG-03 | Phase 10 | Pending |
| OUT-01 | Phase 11 | Pending |
| OUT-02 | Phase 11 | Pending |
| OUT-03 | Phase 11 | Pending |
| UX-01 | Phase 12 | Pending |
| UX-02 | Phase 12 | Pending |
| UX-03 | Phase 12 | Pending |
| UX-04 | Phase 12 | Pending |
| DOC-01 | Phase 13 | Pending |
| DOC-02 | Phase 13 | Pending |
| DOC-03 | Phase 13 | Pending |

**Coverage:**
- v2.0 requirements: 13 total
- Mapped to phases: 13
- Unmapped: 0

---
*Requirements defined: 2026-03-14*
*Last updated: 2026-03-14 after roadmap creation*
