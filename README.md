# fyodoriv/homebrew-tap

The Homebrew tap for [agentbrew](https://github.com/fyodoriv/agentbrew) and its tools. agentbrew installs one set of skills, rules, hooks and MCP servers into every AI coding agent on your Mac.

## Install

```bash
brew tap fyodoriv/tap
brew install fyodoriv/tap/<formula>
```

## Formulae

| Formula | What it installs | Status |
|---|---|---|
| `agentbrew-hook` | agentbrew's native hook runner | Coming with agentbrew's revamp milestone M4 |
| `agentbrew` | the agentbrew CLI | Planned; replaces the npm package |
| `tasks-md` | the `tasks.md` task-file linter | Planned |

There are no formulae yet. This table changes when each one ships.

## How updates arrive

Nobody edits this repo by hand. Each tool's own GitHub Actions release job updates its formula here after a green release. Run `brew upgrade` to get the new version.

## Problems and ideas

Open an issue in the tool's own repo, for example [agentbrew issues](https://github.com/fyodoriv/agentbrew/issues).

## Removed: taskgrind

`taskgrind` was removed on 2026-11-18. Its useful parts moved into agentbrew's `grind` skill. If you still have it installed:

```bash
brew uninstall taskgrind
```
