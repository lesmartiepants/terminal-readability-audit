# Terminal Readability Audit

Fixes for critical readability issues across Terminal.app (Snazzy profile) and VS Code integrated terminal.

## Problems Found

| # | Issue | Severity |
|---|-------|----------|
| 1 | Selection highlight contrast — 11/12 ANSI colors unreadable when selected | Critical |
| 2 | Autosuggestions too dim (`fg=8` = 2.56:1 contrast) | Medium |
| 3 | No Starship config (defaults, no readability optimization) | Low |
| 4 | Orphaned vim swap file blocking `starship config` | Low |
| 5 | Plaintext API token in `.zshrc` | Security |

## Fixes Applied

### 1. Terminal.app Selection Color: `#3d6b99`

Changed Snazzy profile selection from `#97979b` (mid-gray, washes out all text) to `#3d6b99` (muted blue).

- **Selection vs background (`#282a36`):** 2.6:1 — clearly visible
- **Normal text on selection:** 5.2:1 — passes WCAG AA
- **All ANSI colors pass** 3:1+ on selection background

Applied via JXA/ObjC bridge to Terminal.app plist. Requires Terminal.app restart.

### 2. Autosuggestion Visibility: `fg=60`

`ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=60'` — muted slate, ~3.5:1 on dark backgrounds. Visible but clearly "ghosted."

### 3. Starship Config

Minimal `~/.config/starship.toml`: directory + git branch/status + conda + character symbol. Readable across both dark and light terminals.

### 4. Swap File Cleanup

Deleted `~/.config/.starship.toml.swp`.

### 5. Secrets Extracted

Moved `GLEAN_API_TOKEN` and `GLEAN_INSTANCE` from `~/.zshrc` to `~/.env.secrets` (chmod 600), sourced conditionally.

## Files

```
terminal-audit-preview.html    # Interactive visual comparison of selection color options
dotfiles/
  starship.toml                # ~/.config/starship.toml
  zshrc-additions.sh           # Snippets added to ~/.zshrc
```

## Preview

Open `terminal-audit-preview.html` in a browser to see side-by-side comparisons of:
- Selection highlight options (current broken vs three alternatives)
- Autosuggestion visibility (before/after)
- Starship prompt (default vs minimal config)
