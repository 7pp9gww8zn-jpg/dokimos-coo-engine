# COO Engine: Out of the Operator Seat

An AI agent that helps you get out of the operator seat. You run it in Claude, in ChatGPT, or in an AI agent tool that opens a folder on your computer (Claude Code, Codex and others). It asks about your business one question at a time. Then it finds the work only you do and writes cards your team or your tools can follow without you.

It thinks things through with you. It does not connect to WhatsApp, your POS, Shopee or email. It does not check anything while you are away, and it never makes a decision for you.

## What's in this folder
| File | What it's for |
|---|---|
| `README.md` | This guide: how to install it, pick a mode and use the skills. |
| `START-HERE.md` | The short version of this guide. |
| `coo-engine.md` | The agent itself: its rules and five of its six skills. Don't edit it. |
| `sort-intake.json` | Sort's suggested replies in folder mode. |
| `put-to-work.md` | The sixth skill, Put to work: it does a card's work with you. Don't edit it. |
| `HELP.md` | How a session works, how to use your cards, and fixes for common problems. |
| `AGENTS.md` | Folder mode's rules. Any AI agent tool reads it. Don't edit it. |
| `CLAUDE.md`, `.agents/`, `.claude/` | Pointers so each tool finds those rules and the skills. Don't edit them. |
| `your-work/` | Folder mode saves your notes and cards here. |
| `install.ps1`, `install.sh` | The one-command installers for Windows and Mac (see "Install on your laptop"). |
| `LICENSE` | You may use it in your own business. |

## Pick a mode
There are two ways to run it. Both use the same agent and give the same cards. They differ in where it runs and how it keeps your notes.

| | Chat mode | Folder mode |
|---|---|---|
| Runs in | Claude or ChatGPT, on the web or in the app | An AI agent tool that opens a folder: Claude Code, Codex and others |
| Plan you need | Any plan, free included | Whatever your tool needs: a paid Claude plan for Claude Code, a ChatGPT plan that includes Codex for Codex |
| Your notes | It gives you a saved block. You copy it and paste it into your next chat. | Saved for you in `your-work/saved-block.md` |
| Your cards | In the chat. Copy out the ones you need. | Saved as files in `your-work/cards/` |
| Pick it if | You want to start in two minutes | You want nothing to copy |

Not sure? Start with chat mode.

## Install on your laptop: one command
This is folder mode on a Windows or Mac laptop. You need Claude Code (with Claude Pro or higher) or Codex (with ChatGPT Plus or higher).

1. **Open the terminal.** On Windows, press the Windows key, type `PowerShell` and press Enter. On a Mac, press Command and Space, type `Terminal` and press Enter.
2. **Install Claude Code or Codex.** You only do this once. Paste one line and press Enter. When it finishes, close the window and open a new one.
   - Claude Code on Windows: `irm https://claude.ai/install.ps1 | iex`
   - Claude Code on Mac: `curl -fsSL https://claude.ai/install.sh | bash`
   - Codex on Windows: `irm https://chatgpt.com/codex/install.ps1 | iex`
   - Codex on Mac: `curl -fsSL https://chatgpt.com/codex/install.sh | sh`
3. **Install the COO Engine and start it.**
   - Windows: `irm https://raw.githubusercontent.com/7pp9gww8zn-jpg/dokimos-coo-engine/main/install.ps1 | iex`
   - Mac: `curl -fsSL https://raw.githubusercontent.com/7pp9gww8zn-jpg/dokimos-coo-engine/main/install.sh | bash`

It puts the engine in a `COO-Engine` folder in your user folder and opens it in Claude Code, or in Codex if that's the one you have. Sign in when it asks. If it asks whether you trust this folder, say yes. If it doesn't start on its own, type `start`.

**Every time after:** paste the same line from step 3. It updates the engine, keeps your notes in `your-work/` and picks up where you stopped.

**On a phone?** Folder mode needs a Windows or Mac computer. On a phone, use chat mode in the Claude or ChatGPT app instead (below).

## Chat mode: before you start
Copying the whole file is easiest on a computer. On a phone, open `coo-engine.md`, select all of it and copy it.

## Install on Claude
Claude has both modes: a Claude Project (chat mode, any plan, free included) or Claude Code (folder mode, paid plan: see "Folder mode" below).

### Chat mode: a Claude Project
1. Open `coo-engine.md` in a text editor (Notepad on Windows, TextEdit on Mac). Select all of it and copy it.
2. Go to claude.ai and click **Projects** in the left sidebar.
3. Click **+ New Project**, call it "COO Engine" and create it.
4. On the project page, click **Set project instructions**. Paste the whole file and click **Save instructions**.
5. On the project page, click **+** next to Project knowledge and upload `put-to-work.md`.
6. Start a new chat inside that project and type `start`.

A free Claude plan can have up to five projects. If your project page looks different and you can't find **Set project instructions**, use "No Projects?" below.

## Install on ChatGPT
In ChatGPT itself you use chat mode, on any plan, free included. For folder mode, use Codex (see "Folder mode" below).

1. Open `coo-engine.md` in a text editor (Notepad on Windows, TextEdit on Mac). Select all of it and copy it.
2. Go to chatgpt.com and click **New project** in the left sidebar. Call it "COO Engine" and create it.
3. In the project, click the **•••** menu at the top, then **Project settings**.
4. Paste the whole file into the instructions and click **Save**.
5. On the project page, add `put-to-work.md` as the only COO Engine project file.
6. Start a new chat inside that project and type `start`.

If ChatGPT says the instructions are too long, something extra was copied. Copy `coo-engine.md` again, and nothing else.

## Folder mode: any AI agent tool
Folder mode runs in an AI agent tool that opens a folder on your computer. The tool reads `AGENTS.md` in this folder, which makes it your COO engine. Tested in Claude Code and Codex CLI.

1. Install it with the one command in "Install on your laptop" above. It opens the folder for you. With another tool, open the COO Engine folder in that tool.
2. If it asks whether you trust this folder, say yes. That lets it save your notes in `your-work/`.
3. Type `start` and press Enter.

It reads the files in this folder and saves your notes in `your-work/`. If it asks to read a file in this folder or save one in `your-work/`, say yes. If it asks to change any other file, run a command or use the web, say no. It doesn't need any of these.

**Every time after:** open the same folder and type `start`. It reads your notes and picks up from your next step.

**Moving from chat mode:** in a text editor, make a file called `saved-block.md` inside `your-work/` and paste your saved block into it. Then type `start`.

### Claude Code
Needs a paid Claude plan. Open the Claude desktop app, sign in, open the Code tab and pick the COO Engine folder.

### Codex
Needs a ChatGPT plan that includes Codex. Open the COO Engine folder in Codex and type `start` in a new session. After updating the folder, open a fresh session so Codex reads the updated `AGENTS.md`.

### Other tools
Tools that read `AGENTS.md`, such as Cursor, GitHub Copilot and OpenCode, should work the same way, but we haven't tested them. If yours answers like a normal coding assistant when you type `start`, type `Read AGENTS.md in this folder and follow it`, then `start`. If that doesn't work, use chat mode.

## No Projects?
This works in Claude and ChatGPT. Paste the whole of `coo-engine.md` as the first message of a new chat, then type `start`. Each time you start a new chat, paste the file again, then your saved block. To use Put to work, also paste `put-to-work.md`.

## Every time after (chat mode)
1. At the end of a chat, it gives you a saved block. Copy it and keep it, for example in your phone's notes.
2. Next time, open a new chat in the same project and paste your saved block first. It picks up from your next step.

## The six skills
Sort starts with one job that still depends on you. You get a first recommendation and a small next step, then choose whether to make a card, sort another job or stop. Reply to a numbered question with `2`, `2, mostly on Mondays`, or your own words.

The agent has six skills, one for each kind of problem. In chat mode, you don't need commands: say what you need in your own words and it picks the skill. If it isn't sure, it asks. In folder mode, you can also type the skill's name to go straight to it. In Claude Code, slash commands work too: `/start-here`, `/sort`, `/systems`, `/issue`, `/grow`, `/worth-it`, `/put-to-work` and `/help-me`.

| Skill | Use it when | In chat mode, say something like | Folder mode, type | What you get |
|---|---|---|---|---|
| **Sort** | You're the bottleneck, or it's your first time | `start` | `start` or `sort` | A list of the jobs only you do, each one marked automate, hand to AI or keep. You get a card for each job you move, and a decision card for the hardest job you keep. |
| **Systems** | A job keeps needing you | "How do I run stock orders without me?" | `systems` | The job set out as trigger, steps, owner, check and record, with the weakest link fixed first |
| **Issue** | Something went wrong today | "A customer got the wrong order today" | `issue` | The cause behind the cause, and a fix card with a date to check it worked. It also adds a line to your Lessons. |
| **Grow** | Sales are stuck or growth leaks | "Why aren't sales growing?" | `grow` | Your rough numbers for attention × conversion × ticket × repeat, the one that leaks most, and a fix card |
| **Put to work** | A card is ready and you want the work done now | "Do the enquiry replies card with me" | `put to work` | It does one real batch with you, on messages or a document you paste: sorted and drafted replies, a finished quote or checklist, a contract broken down line by line, or a practice run of a hard conversation. Nothing is sent: you or your checker approve it. You get an agent card and a trust step that only you move up. |
| **Worth it** | You're thinking of moving someone's work to AI | "Should AI take over my receptionist's work?" | `worth it` | The costs worked out line by line in RM, how many months until it pays for itself, what could go wrong, and a decision card |

Each card says who does the job, the steps, and how you'll know it ran. To find out how to use each kind of card, see "Using your cards" in `HELP.md`.

## Help
- Type `help`, in either mode. It fixes the problem with you, then carries on.
- `HELP.md` explains how a session works and has fixes for both modes.

## Updating to a new version
- **Chat mode:** copy the new `coo-engine.md` and replace the old text in your Project's instructions. Keep using your saved block as before.
- **Folder mode:** paste the install command from "Install on your laptop" again. It replaces the engine files and never changes your `your-work` folder.

## Keep these out of the chat
Passwords, bank details and customers' personal data. Use placeholders like [customer name].

## Licence
For use in your own business. Don't sell it or share it outside your business. The cards and plans it makes are yours to use with your team. See `LICENSE`.
