---
name: getting-started
description: Use when a user installs or activates the PayHelm plugin, asks how to connect PayHelm, mentions authentication or login problems with PayHelm, or asks what PayHelm can do. Explains how to connect the PayHelm MCP server via OAuth and what data and actions become available.
---

# Getting started with PayHelm

PayHelm connects Claude to a merchant's e-commerce data and marketing tools
through the hosted PayHelm MCP server (`https://mcp.payhelm.com`). It acts as a
business analyst: it reads real order, revenue, advertising, email, shipping,
inventory, and web-traffic data and can take actions on connected platforms.

## Connecting

The PayHelm server uses OAuth 2.0 — there are no API keys to paste.

1. When the plugin is enabled, Claude prompts you to connect the `payhelm`
   connector. Approve the connection.
2. A PayHelm login page opens in your browser. Sign in with your PayHelm
   account (the same credentials you use at `https://app.payhelm.com`).
3. Approve the requested access. You're returned to Claude and the tools become
   available.

If you don't have a PayHelm account yet, create one at
`https://payhelm.com` and connect your store(s) from the Integrations page
before using the plugin.

## What you can do once connected

- **Reporting** — orders, line items, customers, products, brands, SKUs,
  trends, and year-over-year comparisons.
- **Advertising** — read and manage Google Ads, Facebook/Meta Ads, Amazon Ads,
  and TikTok campaigns; keyword planning; conversion setup.
- **Email & SMS marketing** — Klaviyo and Mailchimp campaigns, flows, segments,
  and lists.
- **Storefronts** — Shopify, BigCommerce, WooCommerce, Wix, eBay, Etsy,
  Walmart, and Amazon orders, products, and inventory.
- **Shipping** — Shippo and Shipsurance shipments, rates, labels, and insurance.
- **Web analytics** — Google Analytics 4 reports, Google Tag Manager, and
  first-party storefront traffic.

## Troubleshooting

- **"API key is required" / not authorized** — the OAuth connection didn't
  complete. Disconnect and reconnect the `payhelm` connector.
- **A platform's data is missing** — that integration isn't connected to your
  PayHelm account. Connect it from the PayHelm Integrations page, then retry.
- Still stuck? Email `success@payhelm.com`.
