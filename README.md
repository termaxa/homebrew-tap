# termaxa Homebrew tap

```bash
brew install termaxa/tap/termaxa
```

Installs the prebuilt binary from [GitHub Releases](https://github.com/termaxa/termaxa/releases),
pinned by sha256. Formula is CI-tested on macOS and Linux on every change.

Termaxa is a Rust hook that stops destructive commands like rm -rf, git reset --hard
and DROP TABLE before AI coding agents run them. When one does run, it backs up the files first, so you can undo it.
Docs and threat model: https://github.com/termaxa/termaxa
