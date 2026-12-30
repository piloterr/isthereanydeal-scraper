<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=isthereanydeal-scraper"><img src="images/banner.png" alt="IsThereAnyDeal Scraper API by Piloterr – scrape IsThereAnyDeal data as JSON" width="100%"></a>
</p>

# IsThereAnyDeal Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=isthereanydeal-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr IsThereAnyDeal Scraper API** lets you extract public data from IsThereAnyDeal as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **IsThereAnyDeal Deal API** — Read one IsThereAnyDeal game by slug or URL: shop price, discount, developer, release date and tags as JSON.
- **IsThereAnyDeal Search API** — Find a PC game on IsThereAnyDeal by title or game URL and get the shop price, discount and image as JSON.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [IsThereAnyDeal Deal API](#isthereanydeal-deal-api) | `/v2/isthereanydeal/deal` | 200 | Read one IsThereAnyDeal game by slug or URL |
| [IsThereAnyDeal Search API](#isthereanydeal-search-api) | `/v2/isthereanydeal/search` | 200 | Find a PC game on IsThereAnyDeal by title or game URL and get the shop price, discount and image as JSON. |

## Table of contents

- [How it works](#how-it-works)
- [IsThereAnyDeal Deal API](#isthereanydeal-deal-api)
- [IsThereAnyDeal Search API](#isthereanydeal-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=isthereanydeal-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## IsThereAnyDeal Deal API

Read one IsThereAnyDeal game by slug or URL: shop price, discount, developer, release date and tags as JSON.

`GET | POST https://api.piloterr.com/v2/isthereanydeal/deal` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | IsThereAnyDeal game slug (the part after /game/ in the address) or full game URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/isthereanydeal/deal",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "portal",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IsthereanydealDeal = {
  id?: string;
  url?: string;
  name?: string;
  shop?: string;
  tags?: string[];
  image?: string;
  price?: number;
  currency?: string;
  discount?: string;
  developer?: string;
  publisher?: string;
  description?: string;
  release_date?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "portal",
});

const response = await fetch(`https://api.piloterr.com/v2/isthereanydeal/deal?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IsthereanydealDeal;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/isthereanydeal/deal
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "portal"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "portal",
  "url": "https://isthereanydeal.com/game/portal/info/",
  "name": "Portal",
  "shop": "Steam",
  "tags": [
    "Puzzle",
    "Puzzle Platformer"
  ],
  "image": "https://assets.isthereanydeal.com/018d937f-1749-73f8-bf5a-8e0aa3cdd9ff/banner600.jpg?t=1787184918",
  "price": 1.93,
  "currency": "EUR",
  "discount": "-80%",
  "developer": "Valve",
  "publisher": "Valve",
  "description": "Portal is a new single player game from Valve. Set in the mysterious Aperture Science Laboratories, Portal has been called one of the mos…",
  "release_date": "10 Oct 2007",
  "price_display": "1,93 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Game slug on IsThereAnyDeal. |
| `url` | string | Address of the game page that was read. |
| `name` | string | Game title. |
| `shop` | string | First word of the name of the shop that offers the price. |
| `tags` | string[] | Genres and tags of the game, up to 12. |
| `image` | string | Address of the game banner. |
| `price` | number | Price of the first offer listed on the page. |
| `currency` | string | EUR, GBP or USD, read from the displayed price. |
| `discount` | string | Discount shown with the offer, for example -80%. |
| `developer` | string | Developer of the game. |
| `publisher` | string | Publisher of the game. |
| `description` | string | Presentation text of the game. |
| `release_date` | string | Release date as written on the page. |
| `price_display` | string | Price as written on the page, with its currency sign. |

## IsThereAnyDeal Search API

Find a PC game on IsThereAnyDeal by title or game URL and get the shop price, discount and image as JSON.

`GET | POST https://api.piloterr.com/v2/isthereanydeal/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Game title or IsThereAnyDeal game URL. A title is turned into the slug of a game page (lowercase, words joined by hyphens). |
| `page` | number | — | Page number, 1 or more. Only page 1 exists: a higher number returns 404. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/isthereanydeal/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "portal",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IsthereanydealSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    shop?: string;
    image?: string;
    price?: number;
    currency?: string;
    discount?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "portal",
});

const response = await fetch(`https://api.piloterr.com/v2/isthereanydeal/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IsthereanydealSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/isthereanydeal/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "portal"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "portal",
      "url": "https://isthereanydeal.com/game/portal/info/",
      "name": "Portal",
      "shop": "Steam",
      "image": "https://assets.isthereanydeal.com/018d937f-1749-73f8-bf5a-8e0aa3cdd9ff/banner600.jpg?t=1787184918",
      "price": 1.93,
      "currency": "EUR",
      "discount": "-80%",
      "price_display": "1,93 €"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 3,
    "total_pages": 1,
    "total_results": 3
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Games found: id (slug), name, url, price, price_display, currency, shop, discount and image. The requested game comes first. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].shop` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].currency` | string |  |
| `results[].discount` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | Page information: page, per_page, total_results, total_pages (always 1) and next (always null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Deal | Search |
|---|---|---|
| cURL (Bash) | [`deal`](examples/curl/deal.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`deal`](examples/php/deal.php) | [`search`](examples/php/search.php) |
| C# | [`deal`](examples/csharp/Deal.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`deal`](examples/go/deal.go) | [`search`](examples/go/search.go) |
| Java | [`deal`](examples/java/DealExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`deal`](examples/ruby/deal.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`deal`](examples/nodejs/deal.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — IsThereAnyDeal plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=isthereanydeal-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape IsThereAnyDeal?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/isthereanydeal/deal` **200**, `/v2/isthereanydeal/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=isthereanydeal-scraper) for plans.

### What data does the IsThereAnyDeal API return?

Each endpoint returns structured JSON: **IsThereAnyDeal Deal** — `id`, `url`, `name`, `shop`, `tags`, `image`; **IsThereAnyDeal Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].shop`, `results[].image`.

### How do I paginate IsThereAnyDeal results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=isthereanydeal-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=isthereanydeal-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=isthereanydeal-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=isthereanydeal-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>IsThereAnyDeal is a trademark of its respective owner. This repository is not affiliated with or endorsed by IsThereAnyDeal. Examples are released under the MIT license.</sub>
