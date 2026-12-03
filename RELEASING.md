# Releasing

For the people who maintain this plugin.

The plugin names one version of the heyweb program and the checksum of each of its files. A new program version reaches people only through a new plugin version.

When a new version of the heyweb program is out:

1. Check that its files answer at `https://app.heyweb.ai/dl/v<version>/<file>`. That address must keep serving the same bytes for as long as a plugin version names it.
2. In step 1 of `skills/heyweb/SKILL.md`, change the version and the checksums in both blocks: five in the block for macOS, Linux and Git Bash, one (the Windows file) in the PowerShell block. Take a system out of the first block when the version does not exist for it; the block then says so.
3. Change the version number in the sentence above the blocks, and in "What it downloads" in `README.md` (twice).
4. Raise `version` in `.claude-plugin/plugin.json` and in `plugin.json`. The two stay the same.
5. Run `claude plugin validate . --strict`, and run the first block once on a computer.
6. Claude's directory picks the commit up from the tracked branch. For ChatGPT and Codex, upload a new ZIP of the folder at platform.openai.com/plugins.

If the skill text of the program changes (`apps/cli/src/agent.rs` in the heyweb repository), bring the same change into `skills/heyweb/SKILL.md`, below the setup section.

The logo is in the folder twice, as the same picture: once in the plugin folder for Claude, where Claude's directory reads it, and once in the assets folder, which the manifest for ChatGPT and Codex names.
