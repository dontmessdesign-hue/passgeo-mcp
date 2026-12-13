# PassGEO MCP — Website Launch Pre-Flight Server (AI Search GEO + WCAG 2.2)

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![MCP Compatible](https://img.shields.io/badge/MCP-Cursor%20%7C%20Claude%20%7C%20Windsurf-indigo)](https://getpassgeo.com)
[![Zero Dependencies](https://img.shields.io/badge/Dependencies-0-emerald)](https://getpassgeo.com)

Give **Cursor**, **Claude Code**, **Claude Desktop**, **Windsurf**, and **VS Code** instant pre-flight checks for **AI Search (GEO)** and **WCAG 2.2 Accessibility** before you ship any website to production.

Zero API keys required. Zero dependencies. Boots in `<1s` via `npx`.

---

## Quick Install (60 Seconds)

### Cursor (`~/.cursor/mcp.json` or `.cursor/mcp.json`)
```json
{
  "mcpServers": {
    "passgeo": {
      "command": "npx",
      "args": ["-y", "github:dontmessdesign-hue/passgeo-mcp"]
    }
  }
}
```

### Claude Code (1-Line CLI)
```bash
claude mcp add passgeo -- npx -y github:dontmessdesign-hue/passgeo-mcp
```

### Claude Desktop (`claude_desktop_config.json`) / Windsurf
```json
{
  "mcpServers": {
    "passgeo": {
      "command": "npx",
      "args": ["-y", "github:dontmessdesign-hue/passgeo-mcp"]
    }
  }
}
```

### Quick Terminal Check (No MCP Client Needed)
```bash
npx -y github:dontmessdesign-hue/passgeo-mcp --check https://yourdomain.com
```

---

## Included MCP Tools

| Tool | What It Does | Output |
| :--- | :--- | :--- |
| **`audit_geo_live`** | Runs a live 16-rule AI Search (GEO) audit via [PassGEO](https://getpassgeo.com) | Score (0–100), Grade, 4 Pillar scores, blocked AI bots, `/llms.txt` status, top findings, and live report URL with **free `robots.txt` & `/llms.txt`** |
| **`check_ai_crawlers`** | Parses `/robots.txt` (RFC 9309) locally | Separates **AI Search Citation bots** (`OAI-SearchBot`, `PerplexityBot`, `Claude-SearchBot`, `Google-Extended`) from **Model Training scrapers** (`GPTBot`, `ClaudeBot`, `CCBot`) + generates dual-policy `robots.txt` |
| **`validate_llms_txt`** | Probes `/llms.txt` & `/llms-full.txt` | Catches SPA/Shopify/WordPress `HTTP 200 text/html` soft-404 traps and checks `llmstxt.org` Markdown structure |
| **`audit_wcag_launch`** | Runs a WCAG 2.2 / US ADA / EU EAA accessibility check via [PassWCAG](https://passwcag.com) | Live accessibility score, critical blockers, and report URL |

---

## 2026 GEO Tool Comparison

| Tool | Pricing Model | Exports WordPress Plugin / Cloudflare Worker? | Best For |
| :--- | :--- | :---: | :--- |
| **PassGEO (`getpassgeo.com`)** | `$29` / `$49` one-time (`$149` DFY) | **Yes** | Fixing technical AI Search blockers once (zero subscriptions) |
| **GeoRankNow / Decoding** | Free web utilities | No (text only) | Quick manual checks |
| **Otterly.ai** | `$29–$489/mo` | No | Monthly prompt tracking |
| **Peec AI** | Monthly SaaS | No | Ongoing LLM mention tracking |
| **Profound** | Enterprise (`$499+/mo`) | No | Enterprise analytics |

---

## Free vs. Optional One-Time Pro Fix Kits

- **100% Free Forever (via MCP & Web)**: Live 16-rule AI Search audit, 12-bot crawler matrix, `/llms.txt` soft-404 check, and free copy-paste homepage `robots.txt` + `llms.txt`.
- **Optional One-Time Pro Fix Kits ([getpassgeo.com](https://getpassgeo.com/pricing) — `$29` / `$49` once)**:
  - **Single-File WordPress Auto-Fix Plugin (`.php`)** — 30-second install, zero coding
  - **Cloudflare Edge Auto-Fix Worker (`HTMLRewriter .js`)** — fixes Shopify, Webflow & static sites with zero theme edits
  - **Multi-Page Deep Crawl (`5–20 pages`)** + complete `/llms-full.txt` + HTML / Next.js / Shopify Liquid `@graph` JSON-LD
  - **White-Label Client PDF Audit** + free verification re-scans
  - Optional **$149 Done-For-You 48h Engineer Deployment**

## License

MIT — built by [PassGEO](https://getpassgeo.com).
