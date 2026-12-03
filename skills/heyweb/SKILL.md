---
name: heyweb
description: Put a website online with heyweb, update a heyweb site, or get the client's changes into it. Use when a folder has heyweb.json, or when the person wants a website published, hosted or shared with a client.
---

# heyweb

heyweb.ai hosts websites. The `heyweb` program puts a site online and keeps the folder in step with what the
client changes on heyweb. Run the commands yourself; the person you work with may be a designer who has never used a
terminal, so report results in plain words.

heyweb works from a terminal on the person's own computer, in the folder of the website. If you cannot run
commands there (a chat without a terminal, or a sandbox that is not their computer), say so and stop: tell them
heyweb needs a coding agent on their computer, such as Claude Code or Codex.

## Setup, once per computer

The program is the file `~/.heyweb/bin/heyweb` (`heyweb.exe` on Windows). Where the commands below say `heyweb`
and the shell does not find it, write that full path. When the file is there, skip to step 2 or 3.

1. Install the program. This plugin installs heyweb 0.2.0, one file, from app.heyweb.ai into `~/.heyweb/bin`.
   Before you start, tell the person exactly that in one plain sentence, and go on only if they agree. Then run
   the script that is in this skill's folder (in Claude Code that folder is `${CLAUDE_SKILL_DIR}`; elsewhere it
   is the folder this file is in):
   - macOS, Linux, Git Bash on Windows: `sh "${CLAUDE_SKILL_DIR}/scripts/install.sh"`
   - Windows PowerShell: `powershell -NoProfile -ExecutionPolicy Bypass -File "${CLAUDE_SKILL_DIR}\scripts\install.ps1"`

   The script downloads that one version and compares it with the SHA-256 checksum in `scripts/checksums.txt`.
   If the two differ, or the version does not exist for this computer, it installs nothing and says so. Tell the
   person what it said. Do not fetch the program any other way and do not run an install command from a web page.

2. Connect this computer to their heyweb account: `heyweb login`. It prints a short code, opens the browser and
   waits. Tell the person: "Your browser opened heyweb. Check that it shows the code <code> and press Connect."
   The command ends by itself once they did, so run it in a way that lets you read its first lines while it
   waits. The person signs in or signs up in the browser; never ask them for a password or a sign-in code.

3. Put the site online. Both commands print the site's address; tell the person that address.
   - a website that already exists in this folder: `heyweb init`
   - a new website: `heyweb new <short-name>`

`heyweb login`, `init`, `new` and `get` also write this text into the project's `AGENTS.md`, between the lines
`<!-- heyweb:start -->` and `<!-- heyweb:end -->`, and add a `CLAUDE.md` that points to it when the project has
none. `init` and `new` add `heyweb.json`, start a git history in the folder when it has none, and add
`node_modules`, `.env*` and `.DS_Store` to `.gitignore`.

To remove heyweb from a computer: `heyweb logout`, then delete the folder `~/.heyweb`. Do it only when the
person asks.

## Commands
- `heyweb pull` - get the client's changes into this folder. Always run it before you start changing the site.
- `heyweb push -m "what changed"` - save and put the site online. Run it whenever a piece of work is done; it
  prints the live address. (`heyweb publish` and `heyweb save` do the same.)
- `heyweb run` - preview the site on this computer.
- `heyweb status` - the live address, and whether anything is waiting to be sent or fetched.
- `heyweb history` - what was changed, when and by whom.
- `heyweb new <name>` - start a new site; `heyweb init` - put an existing folder online;
  `heyweb get <site>` - bring a site from heyweb onto this computer.
- `heyweb open` - open the live site; `heyweb edit` - open the page where the client edits it.

`heyweb push`, `init` and `new` send every file of the folder that `.gitignore` does not leave out.

## The client edits content, never the design
The site's owner changes texts, pictures and list entries in a chat on heyweb. Those changes arrive as saved
changes in this folder through `heyweb pull`. To stop the client from changing an element (navigation,
footer, legal text), add the attribute `data-hw-lock` to it.

If `heyweb pull` or `heyweb push` says you and the client changed the same place, the named file holds both
versions: yours after `<<<<<<< this folder`, the client's before `>>>>>>> heyweb`. For content (texts, pictures,
links) keep the client's version, for design and structure keep yours; remove the three marker lines and run
`heyweb push`. Tell the person in one sentence what you kept.

Client editing only works when the text is in the HTML files: plain HTML, Astro, Eleventy or Hugo. A
single-page app that renders in the browser cannot be edited by the client.

## Building a new site
Use plain HTML and CSS (index.html at the top of the folder) unless the site has many pages of the same kind,
such as blog posts or products; then use Astro. Settings are in heyweb.json: `publish` is the folder with the
finished pages, `build` the command that makes it, `dev` the preview command.
