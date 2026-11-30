# Help

## How a session works

When Sort offers choices, type a number, add a detail after it, or answer in your own words.
1. Type `start`. It asks one question at a time.
2. First it asks about your business: what you sell, who works with you, where work reaches you.
3. Then it lists the jobs only you do. Rough answers are fine. If you are guessing, say so.
4. It sorts each job into AUTOMATE, HAND TO AI or KEEP, with a reason. Say if one looks wrong.
5. You get a card for each job you agree to move, and a decision card for the hardest job you keep.
6. It ends with your saved block. In folder mode, it saves it to `your-work/saved-block.md` for you.

Type `help` at any time if something looks off.

## Using your cards
- **AUTOMATE card:** give it to the role named on it. Fill in the name, then check it on the date on the card.
- **HAND TO AI card:** the staff member pastes the prompt into their own Claude or ChatGPT chat, then pastes in the message they need help with. A person checks the answer before it goes out.
- **Decision card:** fill in "Your call". It's your decision.
- **Agent card (Put to work):** it says who runs the agent, who checks it and which trust step it is on. Paste its five parts where it runs, check every piece before it goes out, and move it up a step only after a week with no fixes.

## If you use Claude or ChatGPT (Way 1)
- **ChatGPT tells you to switch to Claude Code.** Open Project settings, paste all of `coo-engine.md` into the instructions, and save. Keep `put-to-work.md` as the only COO Engine file in Project files. Start a new chat inside the project and type `start`.
- **ChatGPT says the instructions are too long.** Something extra was copied, or the file was changed. Copy all of `coo-engine.md` again and nothing else.
- **There is no Projects button.** Paste the whole file as the first message of a new chat, then type `start`. Next time, paste the file again, then your saved block.
- **A new chat doesn't know your business.** Paste your saved block at the start of the chat.
- **You lost your saved block.** Open the old chat (Projects keep old chats in a list), go to the end and copy it. If it's gone, type `start` and begin again.
- **A long chat starts to drift or forget things.** Open a new chat and paste your saved block.
- **It stopped halfway through an answer.** Type `continue`. If the app says you've hit a limit, come back later and carry on in the same chat.
- **It replies in the wrong language.** Tell it which language you want.
- **It offers to do things for you, like send messages or check your sales.** It can't. Tell it so, and ask for the team or tool way.

## If you use an AI agent tool (Way 2)
- **Codex tells you to switch to Claude Code.** Update to the current COO Engine folder, open it in a fresh Codex session, and type `start`.
- **There is no Code tab.** Claude Code needs a paid Claude plan. Use another AI tool, such as Codex, or Way 1, instead.
- **It answers like a normal coding assistant, not the COO engine.** Your tool may not read `AGENTS.md` by itself. Type `Read AGENTS.md in this folder and follow it`, then `start`. If that doesn't work, use Way 1.
- **It asks whether you trust this folder.** Say yes. That lets it save your notes in `your-work`.
- **`/start-here` doesn't work.** Type `start` instead; slash commands only work in Claude Code. If `start` doesn't work either, you may have opened the wrong folder. Open the folder that has `START-HERE.md` in it.
- **It asks to edit a file.** Say yes only for files in `your-work`. It should never ask to change other files, run commands or use the web. If it does, say no.
- **Your notes are missing.** Look for `your-work/saved-block.md`. Type `help` and it will check the folder for you.
- **You want to start fresh.** Move `your-work/saved-block.md` and the `your-work/cards` folder somewhere else (keep them), then type `start`.

## Keep these out of the chat
Passwords, bank details and customers' personal data. Use placeholders like [customer name].
