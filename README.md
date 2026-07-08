# PayHelm plugin for Claude

PayHelm's AI business analyst for e-commerce merchants. This plugin connects
Claude to the hosted PayHelm MCP server (`https://mcp.payhelm.com`), giving
Claude access to your orders, revenue, advertising, email marketing, shipping,
inventory, and web-traffic data across the platforms you've connected to
PayHelm.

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
