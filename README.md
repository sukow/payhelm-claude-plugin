# PayHelm plugin for Claude

PayHelm's AI business analyst for e-commerce merchants. This plugin connects
Claude to the hosted PayHelm MCP server (`https://mcp.payhelm.com`), giving
Claude access to your orders, revenue, advertising, email marketing, shipping,
inventory, and web-traffic data across the platforms you've connected to
PayHelm.

## Repository layout

```
payhelm-claude-plugin/
├── .claude-plugin/
│   ├── plugin.json       # plugin manifest (required)
│   └── icon.png          # listing icon (square PNG, 1024 px)
├── .mcp.json             # remote MCP connector config
├── skills/
│   └── getting-started/
│       └── SKILL.md      # setup / onboarding skill
├── LICENSE               # MIT
└── README.md
```

This repo is a **thin wrapper** for Claude's plugin directory. The actual MCP
server and business logic run at `https://mcp.payhelm.com`.

## Package for Claude upload

Anthropic accepts either a **public GitHub repo link** or a **zip file** in the
plugin submission form. Use these steps to build the zip locally.

### 1. Validate the plugin

From the repo root:

```bash
claude plugin validate .
```

Fix anything reported before packaging.

### 2. Create the upload zip

The zip must contain the **plugin files at the top level** — not wrapped in an
extra parent folder. After unzipping, you should see `.claude-plugin/`,
`.mcp.json`, `skills/`, `LICENSE`, and `README.md` immediately.

**Option A — use the helper script (recommended):**

```bash
chmod +x scripts/package-plugin.sh
./scripts/package-plugin.sh
```

This writes `dist/payhelm-claude-plugin.zip`.

**Option B — manual zip from repo root:**

```bash
mkdir -p dist
zip -r dist/payhelm-claude-plugin.zip . \
  -x '.git/*' \
  -x 'dist/*' \
  -x 'scripts/*' \
  -x '*.zip' \
  -x '.DS_Store'
```

### 3. Upload in Claude

1. Open the plugin submission form (Team Owner: Claude admin settings →
   Directory → Plugins → submit).
2. Choose **upload a zip file** (instead of GitHub URL, if you prefer).
3. Upload `dist/payhelm-claude-plugin.zip`.
4. Complete the listing fields (description, docs URL, privacy policy URL,
   icon, test account credentials).

### What to exclude from the zip

Do **not** include:

- `.git/`
- `dist/` or other `*.zip` files
- `scripts/` (packaging helpers only)
- editor cruft (`.DS_Store`, `.idea/`, `.vscode/`)

The `.gitignore` in this repo keeps those out of git; the packaging script
excludes them from the zip as well.

## What's included

- **MCP connector** (`payhelm`) — a remote, OAuth-authenticated MCP server
  exposing ~260 tools for reporting, advertising, email/SMS marketing,
  storefront management, shipping, and analytics.
- **`getting-started` skill** — guides Claude and the user through connecting
  the server and explains available capabilities.

## Requirements

- A PayHelm account (`https://payhelm.com`) with at least one store or
  integration connected.
- The plugin authenticates with **OAuth 2.0** — no API keys or tokens to paste.

## Installation

Install from the Claude plugin directory, or add this repository directly:

```
/plugin marketplace add sukow/payhelm-claude-plugin
/plugin install payhelm@payhelm-claude-plugin
```

When enabled, approve the `payhelm` connector and sign in with your PayHelm
account. See the `getting-started` skill for the full connection walkthrough.

## Supported platforms

Shopify, Amazon, BigCommerce, WooCommerce, Wix, eBay, Etsy, Walmart, PayPal,
Google Ads, Facebook/Meta Ads, Amazon Ads, TikTok Ads, Google Analytics 4,
Google Tag Manager, Google Merchant Center, Klaviyo, Mailchimp, Shippo,
Shipsurance, ChannelAdvisor, Feedonomics, and more.

## Support

- Help center: https://payhelm.com/help
- Email: success@payhelm.com

## Privacy

PayHelm accesses only the data in accounts you explicitly connect, and only
after you complete the OAuth consent flow. See our privacy policy at
https://payhelm.com/privacy for data collection, usage, storage, retention,
and third-party sharing details.
