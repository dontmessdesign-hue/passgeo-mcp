# PassGEO MCP — Website Launch Pre-Flight Server (AI Search GEO + WCAG 2.2)

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-dontmessdesign-hue-passgeo-mcp-e07a108c/badge.svg)](https://www.tensorblock.co/mcp/servers/github-dontmessdesign-hue-passgeo-mcp-e07a108c)

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![MCP Compatible](https://img.shields.io/badge/MCP-Cursor%20%7C%20Claude%20%7C%20Windsurf-indigo)](https://getpassgeo.com)
[![Zero Dependencies](https://img.shields.io/badge/Dependencies-0-emerald)](https://getpassgeo.com)
[![dontmessdesign-hue/passgeo-mcp MCP server](https://glama.ai/mcp/servers/dontmessdesign-hue/passgeo-mcp/badges/score.svg)](https://glama.ai/mcp/servers/dontmessdesign-hue/passgeo-mcp)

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

## Included MCP Tools (8 Zero-Dependency Tools)

| Tool | What It Does | Output |
| :--- | :--- | :--- |
| **`probe_ai_firewall`** | Sends live HTTP probes using real AI crawler User-Agents (`OAI-SearchBot`, `PerplexityBot`, `Claude-SearchBot`, `GPTBot`) | Detects silent **Cloudflare WAF / Bot Fight Mode `403`/`429` or challenge pages** even when `robots.txt` says `Allow: /`, plus outputs a ready-to-paste Cloudflare WAF Skip expression |
| **`run_launch_preflight`** | **Signature Dual-Compliance Gate**: runs BOTH live AI Search (GEO) via [PassGEO](https://getpassgeo.com) AND WCAG 2.2 / US ADA / EU EAA accessibility via [PassWCAG](https://passwcag.com) in parallel | Combined Launch Gate pass/fail summary, both live report URLs, and an embeddable `PassGEO AI Ready` SVG badge |
| **`generate_llms_txt`** | Fetches any live site and scaffolds a clean `llmstxt.org`-compliant `/llms.txt` Markdown file locally | Ready-to-save `llms.txt` with title, summary, and discovered canonical internal links |
| **`generate_ai_robots_txt`** | Generates a clean dual-policy `robots.txt` locally with optional `allowPaths` / `disallowPaths` per-path overrides | Explicitly allows AI Search citation bots (`OAI-SearchBot`, `PerplexityBot`, `Claude-SearchBot`, `Google-Extended`) on allowed paths (with RFC 9309 wildcard guard for `User-agent: *`) while optionally blocking unpaid model-training scrapers (`GPTBot`, `ClaudeBot`, `CCBot`) |
| **`audit_geo_live`** | Runs a live 16-rule AI Search (GEO) audit via [PassGEO](https://getpassgeo.com) | Score (0–100), Grade, 4 Pillar scores, blocked AI bots, `/llms.txt` status, top findings, and live report URL with **free `robots.txt` & `/llms.txt`** |
| **`check_ai_crawlers`** | Parses `/robots.txt` (RFC 9309) locally | Separates **AI Search Citation bots** from **Model Training scrapers** + recommends a dual-policy `robots.txt` |
| **`validate_llms_txt`** | Probes `/llms.txt` & `/llms-full.txt` | Catches SPA/Shopify/WordPress `HTTP 200 text/html` soft-404 traps and checks `llmstxt.org` Markdown structure |
| **`audit_wcag_launch`** | Runs a WCAG 2.2 / US ADA / EU EAA accessibility check via [PassWCAG](https://passwcag.com) | Live accessibility score, critical blockers, and report URL |

---

## Example Prompts Inside Cursor / Claude Code

- *"Before we deploy, run `run_launch_preflight` on `https://mysite.com` to verify both AI Search (GEO) and WCAG 2.2 legal accessibility."*
- *"Call `generate_llms_txt` and `generate_ai_robots_txt` for `https://mysite.com` and save both files into `public/`."*
- *"Use `check_ai_crawlers` on `https://mystore.com` to make sure we aren't blocking `OAI-SearchBot` or `PerplexityBot`."*

---

## Free vs. One-Time Pro Fix Kits (Zero Subscriptions)

- **100% Free Forever (via MCP & Web)**:
  - Live 16-rule AI Search audit, 12-bot crawler matrix, `/llms.txt` soft-404 check, local `llms.txt` & `robots.txt` generators, and embeddable `PassGEO AI Ready` SVG badges.
- **Optional One-Time Pro Fix Kits ([getpassgeo.com](https://getpassgeo.com/pricing) — `$29` / `$49` once, no `$199/mo` SaaS)**:
  - **Single-File WordPress Auto-Fix Plugin (`.php`)** — 30-second install, zero coding
  - **Cloudflare Edge Auto-Fix Worker (`HTMLRewriter .js`)** — fixes Shopify, Webflow & static sites with zero theme edits
  - **Multi-Page Deep Crawl (`5–20 pages`)** + complete `/llms-full.txt` + HTML / Next.js / Shopify Liquid `@graph` JSON-LD
  - **White-Label Client PDF Audit** + free verification re-scans
  - Optional **$149 Done-For-You 48h Engineer Deployment**

## License

MIT — built by [PassGEO](https://getpassgeo.com).
