# claude-git-tools

A collection of git subcommands powered by [Claude Code](https://docs.anthropic.com/en/docs/claude-code).

## Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and authenticated

## Available tools

| Command | Description |
|---------|-------------|
| `git rebase-claude` | Automatic conflict resolution during rebase |

## Installation

```bash
git clone https://github.com/<your-username>/claude-git-tools.git
cd claude-git-tools
./install.sh
```

Custom install directory:

```bash
INSTALL_DIR=/usr/local/bin ./install.sh
```

All tools are installed as `git-*` executables, making them available as native git subcommands.

## Uninstall

```bash
./uninstall.sh
```

## Tools

### git rebase-claude

Wraps `git rebase` with automatic conflict resolution. When a conflict is detected, Claude Code reads the conflicted files, resolves the merge markers intelligently, and continues the rebase.

```bash
git rebase-claude master
git rebase-claude origin/main
```

**How it works:**

1. Runs `git rebase` with your arguments
2. Detects conflicts and lists affected files
3. Calls Claude Code to resolve conflict markers
4. Stages resolved files and continues the rebase
5. Loops automatically for multi-commit rebases
6. Falls back to manual mode if Claude cannot fully resolve

## Contributing

To add a new tool:

1. Create a `git-<name>` script in `bin/`
2. Make it executable
3. Document it in this README
4. Submit a PR

## License

MIT
