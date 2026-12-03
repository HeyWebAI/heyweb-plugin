# Releasing

For the people who maintain this plugin.

The plugin names one version of the heyweb program and the checksum of each of its files. A new program version reaches people only through a new plugin version.

When a new version of the heyweb program is out:

1. Check that its files answer at `https://app.heyweb.ai/dl/v<version>/<file>`. That address must keep serving the same bytes for as long as a plugin version names it.
2. Replace the lines in `skills/heyweb/scripts/checksums.txt`: one line per file, the SHA-256 checksum, two spaces, then `v<version>/<file>`. Leave out a system the version does not exist for; the install scripts then say so.
3. Change the version number in the text: step 1 of `skills/heyweb/SKILL.md`, and "What it downloads" in `README.md` (twice).
4. Raise `version` in `.claude-plugin/plugin.json` and in `plugin.json`. The two stay the same.
5. Run `claude plugin validate . --strict`, and run `sh skills/heyweb/scripts/install.sh` once on a computer.
6. Claude's directory picks the commit up from the tracked branch. For ChatGPT and Codex, upload a new ZIP of the folder at platform.openai.com/plugins.

If the skill text of the program changes (`apps/cli/src/agent.rs` in the heyweb repository), bring the same change into `skills/heyweb/SKILL.md`, below the setup section.
