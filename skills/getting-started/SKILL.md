---
name: getting-started
description: Use when a user installs or activates the PayHelm plugin, asks how to connect PayHelm, mentions authentication or login problems with PayHelm, or asks what PayHelm can do. Explains how to connect the PayHelm MCP server via OAuth and what data and tools become available.
---

# Getting started with PayHelm

This plugin connects Claude to a merchant's e-commerce data and marketing
tools through the hosted PayHelm MCP server (`https://mcp.payhelm.com/mcp`).
Once connected, Claude can act as a business analyst: it reads real order,
revenue, advertising, email, shipping, inventory, and web-traffic data from the
platforms the merchant has connected to PayHelm and answers questions about
them.

## Connecting

The PayHelm server uses OAuth 2.0. There are no API keys to paste.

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

- **Reporting**: orders, line items, customers, products, brands, SKUs,
  trends, and year-over-year comparisons.
- **Advertising**: performance reporting for Google Ads, Facebook/Meta Ads,
  Amazon Ads, and TikTok Ads, plus keyword research and campaign management.
- **Email & SMS marketing**: Klaviyo and Mailchimp campaigns, flows, segments,
  and lists.
- **Storefronts**: Shopify, BigCommerce, WooCommerce, Wix, eBay, Etsy,
  Walmart, and Amazon orders, products, and inventory.
- **Shipping**: Shippo and Shipsurance shipments, rates, labels, and insurance.
- **Web analytics**: Google Analytics 4 reports, Google Tag Manager, and
  first-party storefront traffic.

## How to work with the tools

- Start with reporting tools. Most questions ("how did sales do last week",
  "which ads had the best ROAS") are answered by a single report.
- Prefer summaries and totals over raw row dumps; ask for a date range and a
  breakdown dimension (product, channel, campaign) rather than every order.
- Some tools change data in a connected platform, such as pausing an ad
  campaign or updating a product. Their descriptions say so. Before running
  one, tell the user exactly what will change and wait for their explicit
  confirmation. Never chain several write actions without checking in.

## Troubleshooting

- **"API key is required" / not authorized**: the OAuth connection didn't
  complete. Disconnect and reconnect the `payhelm` connector.
- **A platform's data is missing**: that integration isn't connected to the
  user's PayHelm account. Connect it from the PayHelm Integrations page, then
  retry.
- Still stuck? For account or data questions, point the user to the PayHelm
  help center at `https://payhelm.com/help`. For a problem with this plugin,
  open an issue at `https://github.com/sukow/payhelm-claude-plugin/issues`.
