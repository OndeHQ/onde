# onde

Typed graph knowledge base. Terminal-native. Agent-first.

CRDT journal as source of truth. Markdown as materialized cache. Directed typed edges with properties. Multi-agent by default. No database. No daemon. Temporal-first. Built in Rust. Single static binary. Zero runtime dependencies.

## Install

### Linux / macOS

```bash
curl -fsSL https://raw.githubusercontent.com/OndeHQ/onde/main/install.sh | bash
```

Or install a specific version:

```bash
curl -fsSL https://raw.githubusercontent.com/OndeHQ/onde/main/install.sh | bash -s -- v0.1.0
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/OndeHQ/onde/main/install.ps1 | iex
```

Or install a specific version:

```powershell
irm https://raw.githubusercontent.com/OndeHQ/onde/main/install.ps1 | iex -Args "v0.1.0"
```

### Manual Install

Download from [GitHub Releases](https://github.com/OndeHQ/onde/releases/latest):

| Platform | Architecture | File |
|----------|-------------|------|
| Linux | x86_64 (glibc) | `onde-v0.1.0-linux-x86_64.tar.gz` |
| Linux | x86_64 (musl) | `onde-v0.1.0-linux-x86_64-musl.tar.gz` |
| Linux | aarch64 | `onde-v0.1.0-linux-aarch64.tar.gz` |
| macOS | x86_64 | `onde-v0.1.0-macos-x86_64.tar.gz` |
| macOS | aarch64 (Apple Silicon) | `onde-v0.1.0-macos-aarch64.tar.gz` |
| Windows | x86_64 | `onde-v0.1.0-windows-x86_64.zip` |

```bash
# Example: Linux x86_64
curl -fSL https://github.com/OndeHQ/onde/releases/latest/download/onde-v0.1.0-linux-x86_64.tar.gz | tar xz -C ~/.onde/bin
```

Then add to PATH: `export PATH="$HOME/.onde/bin:$PATH"`

## Quick Start

```bash
# Initialize workspace
mkdir my-project && cd my-project
echo '## My first node\ntype:: note\n\nHello world.' > note.md
onde lint
onde find note
```

## Documentation

Full documentation: [OndeHQ/onde-onde](https://github.com/OndeHQ/onde-onde)

## License

MIT
