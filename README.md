# Homebrew Tap for BCD: Remote Computer Control (`mikey92/bcd`)

[![Website](https://img.shields.io/badge/Website-usebcd.com-2563eb?style=flat-square)](https://usebcd.com)

Official Homebrew tap for [`bcd-mcp`](https://github.com/mikey92/bcd-mcp), the zero-dependency CLI connection helper and health checker for [**BCD: Remote Computer Control**](https://usebcd.com) — the OAuth 2.1 Remote MCP server for **Windows PC, Mac, and Linux desktop & terminal** control from ChatGPT, Gemini, Google Antigravity, Meta Muse, Cursor, VS Code, and Codex.

## Install via Homebrew (macOS & Linux)

```bash
brew tap mikey92/bcd
brew install mikey92/bcd/bcd
bcd-mcp doctor
```

## Pair Your Computer & Connect AI Clients

1. **Install the BCD background agent** (zero open ports, starts read-only inside folders you choose):
   - **macOS / Linux:** `curl -fsSL https://bcd.snack-wrap.com | bash`
   - **Windows 10 / 11 ([Windows guide](https://usebcd.com/windows)):** `irm https://bcd.snack-wrap.com/install.ps1 | iex`
2. **Connect your AI client:**
   ```bash
   bcd-mcp connect chatgpt
   bcd-mcp connect cursor
   bcd-mcp connect vscode
   bcd-mcp connect codex
   bcd-mcp connect gemini
   bcd-mcp config
   ```

## Documentation & Links

- **Official Website:** [https://usebcd.com](https://usebcd.com)
- **MCP Connector Guide:** [https://usebcd.com/guides/mcp-connector](https://usebcd.com/guides/mcp-connector)
- **IDE & CLI Setup Guide:** [https://usebcd.com/help/connect-coding-apps](https://usebcd.com/help/connect-coding-apps)
- **Document & App Workflows:** [Excel](https://usebcd.com/apps/excel) · [PDF & OCR](https://usebcd.com/apps/pdf) · [Word](https://usebcd.com/apps/word) · [Pages, Numbers & Keynote](https://usebcd.com/apps/iwork) · [Apple Notes](https://usebcd.com/apps/notes) · [iOS Xcode & TestFlight](https://usebcd.com/ios)
- **Comparisons:** [BCD vs Desktop Commander](https://usebcd.com/compare/desktop-commander) · [BCD vs Shellway](https://usebcd.com/compare/shellway) · [BCD vs Local MCP + ngrok](https://usebcd.com/compare/local-mcp-ngrok)
- **Pricing (1 computer free):** [https://usebcd.com/pricing](https://usebcd.com/pricing)
- **Security, Ed25519 Verification & SBOM:** [https://usebcd.com/security](https://usebcd.com/security)
