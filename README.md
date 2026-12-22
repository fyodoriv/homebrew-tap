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
| `agentbrew-hook` | agentbrew's native hook runner | Ready |
| `agentbrew` | the agentbrew CLI | Ready; replaces the npm package |
| `tasks-md` | native checks for `TASKS.md` files and task issues | Ready; built from source |

`tasks-md` replaces the old npm packages `@tasks-md/cli`, `@tasks-md/lint`, `@tasks-md/parser` and `tasks-mcp` for checks. It has no MCP server.

## How updates arrive

The release job in agentbrew updates `agentbrew` and `agentbrew-hook` here after a green release. Do not edit those two by hand.

`tasks-md` changes rarely, so a pull request updates it: push a `native-v<version>` tag in [tasksmd/tasks.md](https://github.com/tasksmd/tasks.md), then change the `url` and `sha256` in `Formula/tasks-md.rb`.

Run `brew upgrade` to get a new version.

## Problems and ideas

Open an issue in the tool's own repo, for example [agentbrew issues](https://github.com/fyodoriv/agentbrew/issues).

## Removed: taskgrind

`taskgrind` was removed on 2026-11-18. Its useful parts moved into agentbrew's `grind` skill. If you still have it installed:

```bash
brew uninstall taskgrind
```
