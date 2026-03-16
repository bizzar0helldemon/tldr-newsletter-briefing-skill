# Setup Guide

Get the Newsletter Briefing skill running on Claude Desktop in about five minutes.

---

## Prerequisites

Before you start, make sure you have:

- **A paid Claude account** (Pro, Max, Team, or Enterprise). Custom skills require a paid plan.
- **Code execution** enabled in your Claude settings (instructions below).
- **Web search** enabled for the conversation where you use the skill (instructions below).

---

## Step 1: Download the Skill Package

Download the file **newsletter-briefing.zip** from the `dist/` folder in this project.

If you are viewing this on GitHub, click into the `dist/` folder, select `newsletter-briefing.zip`, and click the download button.

**You should see:** A file called `newsletter-briefing.zip` in your Downloads folder.

---

## Step 2: Enable Code Execution

Code execution lets Claude create and work with files. Skills need this to function.

1. Open [claude.ai](https://claude.ai) and sign in.
2. Click your **profile icon** in the bottom-left corner.
3. Select **Settings**.
4. Find **Feature Preview** (or **Capabilities**).
5. Toggle **Code Execution** to ON.

**You should see:** The toggle is switched on (highlighted or blue).

> If you do not see a Code Execution toggle, your account may already have it enabled by default. Proceed to the next step.

---

## Step 3: Upload the Skill

1. Look for the **paintbrush icon** labeled **Customize** in the bottom-left sidebar.
2. Click it to open the Customize panel.
3. Click **Skills**.
4. Click **Add Skill** (or the **+** button).
5. Choose the `newsletter-briefing.zip` file you downloaded in Step 1.

**You should see:** "newsletter-briefing" appears in your skills list with a description that starts with "Generates a TLDR-style newsletter briefing."

> If you do not see a Customize option, check **Settings** > **Features** > **Skills** instead. The exact location may vary slightly depending on your Claude version.

---

## Step 4: Enable Web Search

Web search lets Claude find current news articles. The research step of the briefing needs this.

1. Start a **new conversation** in Claude.
2. Look for the **web search icon** near the chat input box (it may look like a globe or magnifying glass).
3. Toggle it to ON for this conversation.

**You should see:** The web search icon appears active or highlighted.

> Web search is toggled per conversation. If you start a new conversation later, you may need to enable it again.

---

## Step 5: Test the Skill

Type one of these requests into the chat:

- "Create a newsletter briefing about AI agents"
- "Give me a tech roundup on the latest cloud computing news"
- "What are the recent developments in Rust? Make a TLDR-style digest"

**You should see:**

1. Claude reads the skill files (you may see a brief "reading files" indicator).
2. Claude searches the web for recent articles on your topic.
3. A formatted briefing appears in the **Artifact panel** on the right side of the screen.
4. The briefing includes categorized sections, headlines, summaries, and bullet points in TLDR's concise style.

Congratulations -- the skill is working! You can copy or download the briefing from the Artifact panel.

---

## Troubleshooting

### The skill does not activate when I type my request

- Open **Customize** > **Skills** and confirm "newsletter-briefing" is listed with the correct description.
- Try a more explicit request: "Use the newsletter-briefing skill to create a briefing about AI agents."
- If you have many skills installed, Claude may pick a different one. Remove or disable other skills temporarily to test.

### Research returns no results or Claude makes up information

- Check that **web search is enabled** for the current conversation (see Step 4).
- Web search is toggled per conversation -- starting a new conversation resets it.
- Try a broader topic. Very niche or brand-new topics may have limited web results.

### No Artifact appears (briefing shows inline instead)

- Check that **Code Execution** is enabled (see Step 2).
- Artifacts require code execution to be active. Without it, Claude will display the briefing directly in the chat instead.
- If the briefing appears in chat, it still contains the same content -- you can copy it from there.

### Where did my briefing go after I closed the conversation?

- Claude's sandbox does not save files between sessions. Copy or download your briefing from the Artifact panel before closing the conversation.
- You can also select all the text in the Artifact and paste it into a document.
