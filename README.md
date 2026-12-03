# heyweb

Put a website online from your coding agent, and let your client change its content by chat.

[heyweb.ai](https://heyweb.ai) hosts static websites. You build the site with a coding agent. Your client later changes texts, pictures and list entries in a chat on heyweb, and never the design. This plugin teaches your agent how to work with heyweb: put a folder online, send your changes, fetch the client's changes, and settle a place you both changed.

The plugin holds one skill, `heyweb`, and the script that installs the heyweb program. It has no MCP server and no hooks.

## Use it

Open your agent in the folder of the website and ask, for example:

- "Put the website in this folder online with heyweb."
- "Get my client's changes from heyweb into this folder."
- "Build a one-page site for a café and put it online with heyweb."

The first time, the agent asks whether it may install the heyweb program. Then it connects your computer to your heyweb account: your browser opens and shows a short code, you check the code and press Connect. If you have no account yet, you make one on that page.

heyweb needs a coding agent that runs commands on your own computer, such as Claude Code or Codex. In a chat without a terminal the skill loads, but it can only tell you that.

Client editing works for sites whose text is in the HTML files: plain HTML, Astro, Eleventy or Hugo. A single-page app that renders in the browser is hosted, but the client cannot edit it.

## What it downloads

One file: the heyweb program, version 0.2.0. The agent downloads it only after you agreed, with the script [skills/heyweb/scripts/install.sh](skills/heyweb/scripts/install.sh) (on Windows PowerShell: [install.ps1](skills/heyweb/scripts/install.ps1)).

- From: `https://app.heyweb.ai/dl/v0.2.0/` and the file for your system: `heyweb-macos-arm64`, `heyweb-macos-x64`, `heyweb-linux-x64`, `heyweb-linux-arm64` or `heyweb-windows-x64.exe`.
- To: the folder `.heyweb/bin` in your user folder. No administrator rights are needed.
- Checked: the script compares the download with the SHA-256 checksum in [skills/heyweb/scripts/checksums.txt](skills/heyweb/scripts/checksums.txt). A download that does not match is deleted and nothing is installed.
- Pinned: the version and the checksums are part of this plugin. The plugin does not update the program by itself, and the program does not update itself. A newer program comes only with a newer version of this plugin.

The program is built by heyweb and is not open source. It is one file that needs no other software.

## What it runs

The agent runs the install script once, and after that only commands of the heyweb program: `login`, `logout`, `init`, `new`, `get`, `push`, `pull`, `status`, `history`, `run`, `open` and `edit`. `heyweb run` shows the site on your computer at `localhost:4000`; if the site's `heyweb.json` names a preview command of its own, it starts that instead. `heyweb open` and `heyweb edit` open a page in your browser.

## What it writes on your computer

- The program: `.heyweb/bin/heyweb` in your user folder.
- Your sign-in for heyweb: in the computer's keychain, or in `.config/heyweb/token` in your user folder where there is no keychain.
- In the website's folder: `heyweb.json` (the site's settings), a git history if the folder has none, the entries `node_modules`, `.env*` and `.DS_Store` in `.gitignore`, a heyweb section in `AGENTS.md`, and a `CLAUDE.md` that points to it if the project has none.

Nothing is written into your agent's own folders.

## What it sends

Everything goes to `app.heyweb.ai` over HTTPS, and nowhere else.

- When you connect: the name of your computer, so that you recognise the connection in your account.
- When a site goes online or is updated: the files of the website's folder that `.gitignore` does not leave out, and with each saved change a name and an email address as its author (the name from your git settings if you have one, and the address you sign in to heyweb with).
- When the agent asks for a site's status or history: the site's name.

The plugin and the program do not track usage, and they read nothing from your conversation with the agent.

## Remove it

1. Run `~/.heyweb/bin/heyweb logout`. It removes the sign-in from this computer.
2. Delete the folder `.heyweb` in your user folder.
3. Remove the plugin in your agent: in Claude Code, `claude plugin uninstall heyweb`.

Your websites stay online. To take one offline or delete it, sign in at [app.heyweb.ai](https://app.heyweb.ai). In a project you no longer host on heyweb you can delete `heyweb.json` and the heyweb section in `AGENTS.md`.

## Help, privacy and license

- Questions and problems: [heyweb.ai/faq](https://heyweb.ai/faq) or hello@heyweb.ai
- Privacy: [heyweb.ai/privacy](https://heyweb.ai/privacy). Terms: [heyweb.ai/terms](https://heyweb.ai/terms)
- heyweb.ai is a product of Boehler Ventures GmbH, Schwarzach, Austria.

The files in this repository (the skill text, the install scripts and the manifests) are under the [MIT license](LICENSE). The license does not cover the heyweb program, the heyweb.ai service, or the heyweb name and logo.
