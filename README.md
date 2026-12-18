<p align="center">
  <a href="https://www.pricebell.dev"><img src="images/banner.png" alt="Google Shopping Price History API by PriceBell" width="100%"></a>
</p>

# Google Shopping Price History API

[![Get API key](https://img.shields.io/badge/PriceBell-Get%20an%20API%20key-111827)](https://www.pricebell.dev/signup) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.pricebell.dev/docs) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **PriceBell Google Shopping Price History API** returns every price PriceBell read for a Google Shopping product ID in a country over a period, oldest first, with the lowest, highest and average of those prices.

- **Price History of Any Product ID** — Every price PriceBell read for a product ID on a marketplace over the period, whoever tracks it, oldest first, with the lowest, highest and average of those prices.
- **Price History of a Tracked Product** — The product's latest state and every price read of the period, oldest first.

Use it for price charts, "is this a good price?" features, deal scoring and pricing research.

| Endpoint | Request | Cost |
|---|---|---|
| [Price History of Any Product ID](#price-history-of-any-product-id) | `GET /history` | Free |
| [Price History of a Tracked Product](#price-history-of-a-tracked-product) | `GET /products/{id}` | No credit |

## Table of contents

- [How it works](#how-it-works)
- [Price History of Any Product ID](#price-history-of-any-product-id)
- [Price History of a Tracked Product](#price-history-of-a-tracked-product)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why PriceBell?](#why-pricebell)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a PriceBell account](https://www.pricebell.dev/signup)** and copy your API key from [your account](https://www.pricebell.dev/app#api).
2. **Call `https://www.pricebell.dev/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or let PriceBell email you when a price moves.

```bash
export PRICEBELL_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Price History of Any Product ID

Every price PriceBell read for a product ID on a marketplace over the period, whoever tracks it, oldest first, with the lowest, highest and average of those prices. A price the store gave in another currency than the marketplace's isn't part of it. A history of more than 5000 points is thinned evenly, keeping its first and last point. No credit is used and nothing is read from Google Shopping, so a product ID nobody tracked yet has an empty history; limited to 600 reads per hour. The free plan reads the last 30 days: history_limited says when the period asked for was cut.

`GET https://www.pricebell.dev/api/v1/history` · **Free** · [API reference](https://www.pricebell.dev/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `google_product_id` | query | string | ✅ | Google Shopping product ID (the catalogid in a Google Shopping link) |
| `marketplace` | query | string (`us`, `gb`, `fr`, `de`, `es`, `it`) | — | Country whose Google Shopping results are read, in its currency, e.g. us (US): us (USD), gb (GBP), fr (EUR), de (EUR), es (EUR), it (EUR), nl (EUR), be (EUR), at (EUR), ch (CHF), ie (EUR), pt (EUR), pl (PLN), se (SEK), d… |
| `days` | query | integer | — | History period in days. The free plan reads the last 30: history_days says which period was returned. |

### Python example

```python
import os

import requests

API_KEY = os.environ["PRICEBELL_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.pricebell.dev/api/v1/history",
    headers=HEADERS,
    params={
        "google_product_id": "6883422599141817139",
        "marketplace": "us",
        "days": "90",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type PriceHistoryOfAnyProductId = {
  google_product_id?: string;
  marketplace?: string;
  currency?: string;
  lowest_price?: number;
  highest_price?: number;
  average_price?: number;
  history_days?: number;
  history_limited?: boolean;
  history?: {
    price?: number;
    in_stock?: boolean;
    coupon?: string;
    seller?: string;
    checked_at?: string;
  }[];
};

const headers = { Authorization: `Bearer ${process.env.PRICEBELL_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "google_product_id": "6883422599141817139",
  "marketplace": "us",
  "days": "90",
});

const response = await fetch(`https://www.pricebell.dev/api/v1/history?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PriceHistoryOfAnyProductId;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "google_product_id": "6883422599141817139",
  "marketplace": "us",
  "currency": "USD",
  "lowest_price": 189.99,
  "highest_price": 249,
  "average_price": 212.99,
  "history_days": 90,
  "history_limited": false,
  "history": [
    {
      "price": 249,
      "in_stock": true,
      "coupon": null,
      "seller": "example",
      "checked_at": "2026-10-01T09:30:35.002Z"
    },
    {
      "price": 189.99,
      "in_stock": true,
      "coupon": null,
      "seller": "example",
      "checked_at": "2026-10-24T08:00:10.913Z"
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `google_product_id` | string | Google Shopping product ID (the catalogid in a Google Shopping link) |
| `marketplace` | string | Google Shopping store |
| `currency` | string | ISO 4217 code of the marketplace |
| `lowest_price` | number | Lowest price of the period |
| `highest_price` | number | Highest price of the period |
| `average_price` | number | Average of the period's prices |
| `history_days` | integer | Days the history covers |
| `history_limited` | boolean | true when the period asked for was cut to the free plan's 30 days |
| `history[]` | object[] |  |
| `history[].price` | number | null when there was no offer |
| `history[].in_stock` | boolean | Whether it was in stock |
| `history[].coupon` | string | Coupon shown, if any |
| `history[].seller` | string | Seller of the offer shown (Buy Box) |
| `history[].checked_at` | string | When Google Shopping was read |

## Price History of a Tracked Product

The product's latest state and every price read of the period, oldest first. The history covers every read of this product ID on this marketplace, including those made before you added it, so a product added today can come with months of prices; created_at says when you added it. A price the store gave in another currency than the marketplace's isn't part of it. A history of more than 5000 points is thinned evenly, keeping its first and last point. The free plan reads the last 30 days: history_limited says when the period asked for was cut.

`GET https://www.pricebell.dev/api/v1/products/{id}` · **No credit** · [API reference](https://www.pricebell.dev/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | product_id returned when the product was added |
| `days` | query | integer | — | History period in days. The free plan reads the last 30: history_days says which period was returned. |

### Python example

```python
import os

import requests

API_KEY = os.environ["PRICEBELL_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30",
    headers=HEADERS,
    params={
        "days": "90",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type PriceHistoryOfATrackedProduct = {
  product_id?: string;
  google_product_id?: string;
  marketplace?: string;
  url?: string;
  title?: string;
  image?: string;
  brand?: string;
  currency?: string;
  price?: number;
  first_price?: number;
  lowest_price?: number;
  highest_price?: number;
  in_stock?: boolean;
  stock?: string;
  coupon?: string;
  seller?: string;
  best_sellers_rank?: string;
  target_price?: number;
  alert_on_drop?: boolean;
  alerts_paused?: boolean;
  interval_minutes?: number;
  status?: string;
  pause_reason?: string;
  last_error?: string;
  found_on?: string[];
  [key: string]: unknown;
};

const headers = { Authorization: `Bearer ${process.env.PRICEBELL_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "days": "90",
});

const response = await fetch(`https://www.pricebell.dev/api/v1/products/8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PriceHistoryOfATrackedProduct;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "product_id": "8f0b3c7e-2a4d-4e51-9c1a-6d2f1b9e7a30",
  "google_product_id": "6883422599141817139",
  "marketplace": "us",
  "url": "https://www.pricebell.dev/go/6883422599141817139?m=us",
  "title": "Apple AirPods Pro 2nd Generation with MagSafe Charging Case",
  "image": "https://www.pricebell.dev/api/images/0123456789abcdef0123456789abcdef.webp",
  "brand": "Apple",
  "currency": "USD",
  "price": 199.99,
  "first_price": 249,
  "lowest_price": 189.99,
  "highest_price": 249,
  "in_stock": true,
  "stock": "12 sellers",
  "coupon": null,
  "seller": "example",
  "best_sellers_rank": null,
  "target_price": 179,
  "alert_on_drop": true,
  "alerts_paused": false,
  "interval_minutes": 1440,
  "status": "active",
  "pause_reason": null,
  "last_error": null,
  "found_on": []
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `product_id` | string | Id of this watchlist entry |
| `google_product_id` | string | The product's Google Shopping id: the number after catalogid: in a Google Shopping link, or the id a search result was returned with |
| `marketplace` | string | Google Shopping store |
| `url` | string | Product page on Google Shopping |
| `title` | string | null until the first check |
| `image` | string | Main product image |
| `brand` | string | Brand shown by Google Shopping |
| `currency` | string | ISO code, e.g. USD, EUR, JPY |
| `price` | number | Latest price; null when there is no offer |
| `first_price` | number | Price at the first check. It starts over, like lowest_price and highest_price, if the price's currency changes. A price the store converted to another currency  |
| `lowest_price` | number | Lowest price seen |
| `highest_price` | number | Highest price seen |
| `in_stock` | boolean | null until the first check |
| `stock` | string | Google Shopping's availability text |
| `coupon` | string | Always null: Google Shopping pages show no coupons |
| `seller` | string | Seller of the offer shown (Buy Box) |
| `best_sellers_rank` | string | Always null: Google Shopping has no Best Sellers Rank |
| `target_price` | number | Alert threshold |
| `alert_on_drop` | boolean | Email when the price drops or the product is offered again (on the free plan, for the first 5 products with an alert) |
| `alerts_paused` | boolean | true when the product has an alert set (alert_on_drop or target_price) but no email goes: past the free plan's 5 products with an alert. A plan or a credit pack |
| `interval_minutes` | integer | Minutes between two checks |
| `status` | string | Paused products aren't checked |
| `pause_reason` | string | Who paused it: user (you, resumed with paused: false) or team (our team: only we resume it, write to us; paused: false answers paused_by_team). null while activ |
| `last_error` | string | Why the last check didn't go through, if it didn't |
| `found_on` | string[] | Always empty: there is no other marketplace to find it on |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `PRICEBELL_API_KEY`.

| Language | `product-history` | `tracked-history` |
|---|---|---|
| cURL (Bash) | [product_history.sh](examples/curl/product_history.sh) | [tracked_history.sh](examples/curl/tracked_history.sh) |
| PHP | [product_history.php](examples/php/product_history.php) | [tracked_history.php](examples/php/tracked_history.php) |
| C# | [ProductHistory.cs](examples/csharp/ProductHistory.cs) | [TrackedHistory.cs](examples/csharp/TrackedHistory.cs) |
| Go | [product_history.go](examples/go/product_history.go) | [tracked_history.go](examples/go/tracked_history.go) |
| Java | [ProductHistoryExample.java](examples/java/ProductHistoryExample.java) | [TrackedHistoryExample.java](examples/java/TrackedHistoryExample.java) |
| Ruby | [product_history.rb](examples/ruby/product_history.rb) | [tracked_history.rb](examples/ruby/tracked_history.rb) |
| Node.js | [product_history.mjs](examples/nodejs/product_history.mjs) | [tracked_history.mjs](examples/nodejs/tracked_history.mjs) |

## Use cases

- **Price charts** — Plot a product's price over time in your app.
- **Deal scoring** — Compare today's price with the lowest and average of the period.
- **Pricing research** — Study how prices move around sales and launches.

## Why PriceBell?

- **A watchlist that runs on its own** — each product is checked on schedule, from every 5 minutes to every 24 hours depending on the plan.
- **34 Google Shopping countries** — from the US, the UK and the euro area to Canada, Brazil, India, Australia and the UAE, each priced in its own currency.
- **Every seller at once** — the offers of a product as sold new, cheapest first, with struck-through prices and the median price.
- **Compare countries** — track the same product in several countries and see where it's cheapest, converted at the day's reference rates.
- **Price history for any product ID** — read every price PriceBell has seen, free and without tracking the product.
- **Pay for what you check** — each price check costs 1 credit (about 30 credits a month for a product checked daily) and failed checks are refunded. Free for 5 products.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a PriceBell account](https://www.pricebell.dev/signup), copy your API key from [your account](https://www.pricebell.dev/app#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.pricebell.dev/api/v1`. Keys start with `pb_`.

### How much does it cost?

`GET /history`: Free, `GET /products/{id}`: No credit. PriceBell is free for 5 products; a product checked daily in one country uses about 30 credits a month, each alert email costs 1 credit and failed checks are refunded. See [PriceBell pricing](https://www.pricebell.dev/pricing).

### Why is the history of my product empty?

`GET /history` reads nothing from Google Shopping, so a product ID nobody tracked yet has an empty history. Track it to start collecting prices.

### Is there a limit?

`GET /history` is free and limited to 600 reads per hour. The free plan reads the last 30 days. A history of more than 5000 points is thinned evenly, keeping its first and last point.

### Which countries are supported?

34: `us`, `gb`, `fr`, `de`, `es`, `it`, `nl`, `be`, `at`, `ch`, `ie`, `pt`, `pl`, `se`, `dk`, `no`, `fi`, `cz`, `hu`, `ro`, `gr`, `tr`, `ca`, `mx`, `br`, `ar`, `cl`, `co`, `au`, `nz`, `in`, `sg`, `ae` and `za`, each in its own currency.

### Where do I find the product ID?

It is the `catalogid` in a Google Shopping link, or the `google_product_id` returned by `GET /search`. A product ID alone works only for a product PriceBell already knows in that country: otherwise send its Google Shopping link.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use PriceBell from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@pricebell/sdk`](https://www.npmjs.com/package/@pricebell/sdk) | `npm install @pricebell/sdk` |
| Python | [`pricebell`](https://pypi.org/project/pricebell/) | `pip install pricebell` |
| Go | [`pricebell-go`](https://pkg.go.dev/github.com/pricebelldev/pricebell-go) | `go get github.com/pricebelldev/pricebell-go` |
| .NET | [`PriceBell`](https://www.nuget.org/packages/PriceBell) | `dotnet add package PriceBell` |
| Ruby | [`pricebell`](https://rubygems.org/gems/pricebell) | `gem install pricebell` |
| PHP | [`pricebell/sdk`](https://packagist.org/packages/pricebell/sdk) | `composer require pricebell/sdk` |
| Java | [`pricebell-java`](https://github.com/pricebelldev/pricebell-java) | build from source, see its README |
| CLI | [`@pricebell/cli`](https://www.npmjs.com/package/@pricebell/cli) | `npm install -g @pricebell/cli` |
| MCP server | [`@pricebell/mcp`](https://www.npmjs.com/package/@pricebell/mcp) | `npx -y @pricebell/mcp` |

## Related repositories

- [Google Shopping Price Tracker API](https://github.com/pricebelldev/google-shopping-price-tracker-api)
- [Google Shopping Price Alerts API](https://github.com/pricebelldev/google-shopping-price-alerts-api)
- [Google Shopping Search API](https://github.com/pricebelldev/google-shopping-search-api)
- [Google Shopping Sellers API](https://github.com/pricebelldev/google-shopping-sellers-api)
- [Google Shopping Price Comparison API](https://github.com/pricebelldev/google-shopping-price-comparison-api)
- [All PriceBell repositories](https://github.com/pricebelldev)

## Support

- 📚 Read the [API reference](https://www.pricebell.dev/docs).
- ✉️ Write to [contact@pricebell.dev](mailto:contact@pricebell.dev).
- 🔑 [Get your API key](https://www.pricebell.dev/signup).

---

<p align="center">
  <a href="https://www.pricebell.dev">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="PriceBell" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.pricebell.dev">PriceBell</a>. Examples are released under the MIT license.</sub>
</p>
