# PayHelm for Claude

PayHelm is the AI business analyst for e-commerce merchants. This official
plugin connects Claude to your PayHelm account so you can ask questions about
your business in plain language and get answers from your real data: orders,
revenue, profit, advertising, email marketing, shipping, inventory, and web
traffic, across every store and marketing platform you have connected to
PayHelm.

## What the plugin contains

- **One remote MCP connector** named `payhelm`, pointing at our hosted MCP
  server at `https://mcp.payhelm.com/mcp` (Streamable HTTP, OAuth 2.0).
- **One skill**, `getting-started`, that explains how to connect your account,
  what you can ask, and how to troubleshoot.

That is the whole plugin. It contains no scripts, hooks, agents, commands, or
local servers, and nothing runs on your machine. All data access happens on
PayHelm's servers after you sign in.

## Requirements

- A PayHelm account at https://payhelm.com with at least one store or
  marketing integration connected.
- Nothing else. Authentication uses OAuth 2.0 in your browser, so there are no
  API keys or tokens to paste.

## Setup

1. Install the plugin from the Claude plugin directory.
2. On the plugin's page, connect the `payhelm` connector. A PayHelm sign-in
   page opens in your browser.
3. Sign in with your PayHelm credentials (the same ones you use at
   https://app.payhelm.com) and approve the requested access.
4. Return to Claude and start asking questions.

Claude Code users can also install directly from this repository:

```
/plugin marketplace add sukow/payhelm-claude-plugin
/plugin install payhelm@payhelm-claude-plugin
```

## Example prompts

- "What was my revenue, order count, and average order value last month
  compared to the month before?"
- "Which products had the highest return on ad spend in Google Ads over the
  last 30 days?"
- "Show me my top 10 customers by lifetime value and when they last ordered."
- "How did the Klaviyo campaign I sent on Monday perform?"
- "Which SKUs are likely to run out of stock in the next two weeks?"

## What you can do once connected

- **Reporting**: orders, line items, customers, products, brands, SKUs, trends,
  cohorts, and year-over-year comparisons.
- **Advertising**: performance reporting for Google Ads, Facebook/Meta Ads,
  Amazon Ads, and TikTok Ads, plus campaign management tools.
- **Email and SMS marketing**: Klaviyo and Mailchimp campaigns, flows, segments,
  and lists.
- **Storefronts**: orders, products, and inventory from Shopify, BigCommerce,
  WooCommerce, Wix, eBay, Etsy, Walmart, and Amazon.
- **Shipping**: Shippo and Shipsurance shipments, rates, and insurance.
- **Web analytics**: Google Analytics 4, Google Tag Manager, and PayHelm's
  first-party storefront traffic data.

Most tools are read-only reports. Tools that change something in a connected
platform (for example pausing an ad campaign or creating a product) are
clearly described as such in their tool descriptions. Claude asks you to
confirm before running one, and PayHelm only exposes those actions for
accounts whose plan and connected integrations allow them.

## Supported platforms

Shopify, Amazon, BigCommerce, WooCommerce, Wix, eBay, Etsy, Walmart, PayPal,
Google Ads, Facebook/Meta Ads, Amazon Ads, TikTok Ads, Google Analytics 4,
Google Tag Manager, Google Merchant Center, Klaviyo, Mailchimp, Shippo,
Shipsurance, ChannelAdvisor, Feedonomics, and more.

## Data handling and privacy

- The plugin sends your requests only to `https://mcp.payhelm.com`. It does
  not contact any other service.
- PayHelm reads only data from the stores and integrations you have connected
  to your PayHelm account, and only after you complete the OAuth consent flow.
- Disconnecting the `payhelm` connector in Claude revokes the plugin's access.
  You can also revoke access from your PayHelm account settings.
- Full details on collection, use, storage, retention, and third-party sharing
  are in our privacy policy at https://payhelm.com/privacy and our terms at
  https://payhelm.com/terms.

## Troubleshooting

- **"Not authorized" or "API key is required"**: the OAuth connection did not
  complete. Disconnect and reconnect the `payhelm` connector.
- **A platform's data is missing**: that integration is not connected to your
  PayHelm account. Connect it from the Integrations page in PayHelm and retry.
- **Numbers look stale**: PayHelm syncs most platforms every few hours. Check
  the integration's last sync time in PayHelm.

## Support

- Help center: https://payhelm.com/help
- Email: success@payhelm.com

## Repository layout

```
payhelm-claude-plugin/
├── .claude-plugin/
│   ├── plugin.json       # plugin manifest
│   └── icon.png          # listing icon
├── .mcp.json             # remote MCP connector config
├── skills/
│   └── getting-started/
│       └── SKILL.md      # setup and onboarding skill
├── LICENSE               # MIT
└── README.md
```

PayHelm is a product of Sukow Inc. © Sukow Inc. All rights reserved.
