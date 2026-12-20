# rhun

![rhun](assets/social/github@2x.png)


## Get rhun

On Linux (x86-64) or macOS (Apple silicon), run:

```sh
curl -fsSL https://github.com/semi-system/rhun/releases/latest/download/install.sh | sh
```

Or use `wget`:

```sh
wget -qO- https://github.com/semi-system/rhun/releases/latest/download/install.sh | sh
```

On Windows 10 (1809 or later) or Windows 11:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = 'Tls12'; & ([scriptblock]::Create((New-Object Net.WebClient).DownloadString('https://github.com/semi-system/rhun/releases/latest/download/install.ps1')))"
```

## Why rhun

When coding agents do more of the heavy lifting, you may not need everything that comes with Vim, Sublime, VS Code, or Zed. You need to read and edit code, run commands, find files, and check what changed.

`rhun` is perfect for such tasks: it is blazing fast, has a minimal memory and disk space footprint, and ships with everything you need:

- **Code editing:** Tabs, syntax highlighting, find and replace, and optional Vim mode.
- **Built-in terminal:** Run your shell, tools, and coding agents right beside the code.
- **Git:** Stage, commit, pull, and push; see changed files, read diffs, and browse commit history. Optionally draft commit messages with your Claude or Codex subscription, or a local Ollama model.
- **Fuzzy search:** Jump to a file or search across the whole project.
- **Agents panel:** See Claude Code, Codex, Grok Build, and OpenCode sessions as they work, and talk to Claude Code from it.
- **Extensions:** Completion, errors, go to definition and rename from your language servers, formatters, charts drawn in a tab, and your own: native programs in Rust, Go, C, or C++ that your coding agent can write from [a template](https://github.com/rhun-editor/template-rust).

<p>
  <img src="assets/social/screenshot-dark.png" width="49%" alt="rhun, dark theme">
  <img src="assets/social/screenshot-light.png" width="49%" alt="rhun, light theme">
</p>

Pick from 40 light and dark themes, one for each mode: rhun switches with your system's dark mode. On Omarchy, choose **Follow Omarchy**, and rhun switches themes with your desktop.

Fast built-in terminal:

<p>
  <img src="assets/social/screenshot-terminal.png" width="49%" alt="Code and the built-in terminal in rhun">
  <img src="assets/social/screenshot-git.png" width="49%" alt="Git history and changed files in rhun">
</p>

[Usage, shortcuts, and configuration](docs/guide.md)

## Contribute

`rhun` welcomes new contributors. Pull requests are open to everyone: it doesn't matter whether a bug fix or a useful addition was created manually or using AI. Every fix matters.
Be reasonable, don't change the core functionality without starting [a discussion](https://github.com/semi-system/rhun/discussions) first, and include a clear rationale for your PR.

As `rhun` doesn't use any telemetry (and will *never* use it), we rely on users to report bugs. Encountered a crash? Something's not right? Please file a [bug report](https://github.com/semi-system/rhun/issues) or fix it yourself and submit a PR.

[MIT license](LICENSE). A fork of [rhun](https://github.com/vshvedov/rhun) by Vladyslav Shvedov.

Built-in font: [SIL Open Font License](assets/fonts/LICENSE-Iosevka.md).
