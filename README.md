<h1 align="center">🔍 Magento 2 SEO Checklist</h1>

<p align="center">
  <b>A practical, prioritized checklist for ranking Magento 2 / Adobe Commerce stores in Google and AI search.</b><br>
  URLs, canonicals, layered navigation, robots.txt, sitemaps, structured data, international SEO, migrations and more. Every item has the config path, command or file you need.
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <img src="https://img.shields.io/badge/Magento-2.4.x-orange.svg" alt="Magento 2.4.x">
  <img src="https://img.shields.io/badge/Adobe%20Commerce-supported-red.svg" alt="Adobe Commerce">
  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg" alt="PRs welcome"></a>
  <a href="https://github.com/ckgiri/magento2-seo-checklist/stargazers"><img src="https://img.shields.io/github/stars/ckgiri/magento2-seo-checklist?style=social" alt="GitHub stars"></a>
</p>

---

## Why this checklist?

Out of the box, Magento creates **duplicate content**: the same product under several URLs, endless layered navigation filter combinations, and sort and pagination parameters. It also lacks features modern SEO needs, such as hreflang and complete structured data. Crawl budget gets wasted, rankings get split across duplicate URLs, and products miss rich results.

- ✅ **Prioritized.** Every section is rated by impact.
- ✅ **Magento-specific.** Exact config paths and admin locations, not generic SEO advice.
- ✅ **Ready-made files:** a tuned `robots.txt` and Product JSON-LD template in [`examples/`](examples/).
- ✅ **An audit script** that checks any live store from the outside in seconds.
- ✅ **Covers AI search**: AI crawlers, `llms.txt` and merchant feeds.

**Who it's for:** Magento developers, SEO specialists, agencies and store owners on Magento Open Source or Adobe Commerce **2.4.x**.

---

## 🚀 Quick start: audit any store in 30 seconds

This needs only `curl` and works from any machine. Pass the store URL, and optionally a product and a category URL:

```bash
curl -fsSL https://raw.githubusercontent.com/ckgiri/magento2-seo-checklist/main/scripts/m2-seo-audit.sh -o m2-seo-audit.sh
bash m2-seo-audit.sh https://example.com https://example.com/some-product.html https://example.com/some-category.html
```

It checks: HTTPS and www redirects, robots.txt, the XML sitemap, noindex, canonical tags, titles and meta descriptions, H1, structured data (JSON-LD), hreflang, correct 404 status, and indexable filter and sort URLs.

---

## 🏆 Top 10 quick wins

| # | Action | Impact | Effort | Section |
|---|---|:---:|:---:|---|
| 1 | Turn on **canonical tags** for products and categories | 🔴 High | 🟢 Low | [§3](#3-canonical-tags-and-duplicate-content) |
| 2 | Stop **layered navigation** from creating thousands of indexable URLs | 🔴 High | 🟡 Medium | [§4](#4-layered-navigation-and-faceted-urls) |
| 3 | Make sure production is **INDEX,FOLLOW** and staging is **NOINDEX** | 🔴 High | 🟢 Low | [§1](#1-technical-foundation) |
| 4 | Set up **robots.txt** and an **XML sitemap**, and submit them | 🔴 High | 🟢 Low | [§5](#5-robotstxt) |
| 5 | Add complete **Product JSON-LD** (price, availability, reviews) | 🔴 High | 🟡 Medium | [§8](#8-structured-data-schemaorg) |
| 6 | **Short product URLs** (no category path) with **301s** on URL key changes | 🟠 Medium | 🟢 Low | [§2](#2-url-structure) |
| 7 | **Unique titles and meta descriptions**, with templates as a fallback | 🟠 Medium | 🟢 Low | [§7](#7-titles-meta-and-on-page-content) |
| 8 | Keep **out-of-stock** pages live, and **301** discontinued ones | 🟠 Medium | 🟢 Low | [§9](#9-out-of-stock-and-discontinued-products) |
| 9 | Pass **Core Web Vitals** | 🟠 Medium | 🟡 Medium | [§12](#12-page-speed-and-core-web-vitals) |
| 10 | Add **hreflang** for multi-language stores | 🔴 High (multi-store) | 🟡 Medium | [§10](#10-international-and-multi-store-seo) |

---

## 📋 Contents

| # | Section | Impact |
|---|---|:---:|
| 1 | [Technical foundation](#1-technical-foundation) | 🔴 |
| 2 | [URL structure](#2-url-structure) | 🟠 |
| 3 | [Canonical tags and duplicate content](#3-canonical-tags-and-duplicate-content) | 🔴 |
| 4 | [Layered navigation and faceted URLs](#4-layered-navigation-and-faceted-urls) | 🔴 |
| 5 | [robots.txt](#5-robotstxt) | 🔴 |
| 6 | [XML sitemap](#6-xml-sitemap) | 🔴 |
| 7 | [Titles, meta and on-page content](#7-titles-meta-and-on-page-content) | 🟠 |
| 8 | [Structured data (Schema.org)](#8-structured-data-schemaorg) | 🔴 |
| 9 | [Out-of-stock and discontinued products](#9-out-of-stock-and-discontinued-products) | 🟠 |
| 10 | [International and multi-store SEO](#10-international-and-multi-store-seo) | 🔴 |
| 11 | [Images](#11-images) | 🟡 |
| 12 | [Page speed and Core Web Vitals](#12-page-speed-and-core-web-vitals) | 🟠 |
| 13 | [Internal linking and navigation](#13-internal-linking-and-navigation) | 🟠 |
| 14 | [AI search and shopping feeds](#14-ai-search-and-shopping-feeds) | 🟠 |
| 15 | [Monitoring and Search Console](#15-monitoring-and-search-console) | 🟠 |
| 16 | [Migrations and replatforming](#16-migrations-and-replatforming) | 🔴 |
| 17 | [Troubleshooting: symptom → fix](#17-troubleshooting-symptom--fix) | — |
| 18 | [Pre-launch checklist](#18-pre-launch-checklist) | — |
| — | [Ready-made files](#-ready-made-files) · [FAQ](#-faq) · [Tools](#-tools) · [Further reading](#-further-reading) | |

**Impact legend:** 🔴 High · 🟠 Medium · 🟡 Low

---

## 1. Technical foundation

**Impact: 🔴 High.** One wrong setting here, such as noindex left on after launch, can remove the whole store from Google.

- [ ] **Robots meta is INDEX,FOLLOW on production** (Content → Design → Configuration → Search Engine Robots):
  ```bash
  bin/magento config:show design/search_engine_robots/default_robots   # should be INDEX,FOLLOW
  ```
  On **staging**, use `NOINDEX,NOFOLLOW` **and** HTTP basic auth. Noindex alone isn't enough to keep staging out of search results.
- [ ] **One host, HTTPS only.** Every variant (`http://`, `www` / non-`www`) should 301-redirect to a single canonical host:
  ```bash
  bin/magento config:set web/url/redirect_to_base 301
  bin/magento config:set web/secure/use_in_frontend 1
  ```
- [ ] **Search-engine-friendly URLs on** (no `index.php` in URLs):
  ```bash
  bin/magento config:set web/seo/use_rewrites 1
  ```
- [ ] **No store code in URLs** unless you deliberately use it for multi-store: `web/url/use_store = 0`.
- [ ] **Return real 404 status codes** for missing pages, not 200 ("soft 404s").
- [ ] **Redirect `/index.php/...` URLs** to their clean versions at the web server.
- [ ] **Keep trailing slashes consistent** for CMS pages and categories, and redirect the other version.

## 2. URL structure

**Impact: 🟠 Medium.** Clean, stable URLs avoid duplicates and keep link value when products change.

| Setting | Config path | Recommended | Why |
|---|---|---|---|
| Use categories path for product URLs | `catalog/seo/product_use_categories` | `0` | One URL per product instead of one per category |
| Create permanent redirect when URL key changes | `catalog/seo/save_rewrites_history` | `1` | Keeps rankings when a URL changes |
| Product URL suffix | `catalog/seo/product_url_suffix` | `.html` or empty | Pick one and **never change it** after launch |
| Category URL suffix | `catalog/seo/category_url_suffix` | `.html` or empty | Same |
| Generate "category/product" URL rewrites | `catalog/seo/generate_category_product_rewrites` | `0` | Smaller `url_rewrite` table, fewer duplicate URLs |
| Page title separator | `catalog/seo/title_separator` | `-` or `\|` | Consistent titles |

```bash
bin/magento config:set catalog/seo/product_use_categories 0
bin/magento config:set catalog/seo/save_rewrites_history 1
bin/magento cache:clean config
```

- [ ] **Readable URL keys:** lowercase, hyphens, the main keyword, no IDs or stop words. For example `/mens-leather-boots.html`, not `/product-12345.html`.
- [ ] **Clean up URL keys on import.** Bulk imports often create keys like `product-name-1`, `-2`, `-3`.
- [ ] **Check URL rewrites** under Marketing → SEO & Search → URL Rewrites, and fix redirect chains (A → B → C should become A → C).

## 3. Canonical tags and duplicate content

**Impact: 🔴 High.** Canonical tags tell Google which URL is the "real" one when several show the same content.

- [ ] **Turn on canonical tags for categories and products:**
  ```bash
  bin/magento config:set catalog/seo/category_canonical_tag 1
  bin/magento config:set catalog/seo/product_canonical_tag 1
  ```
- [ ] **Check the canonical on real pages:**
  ```bash
  curl -s https://example.com/some-product.html | grep -io '<link rel="canonical"[^>]*>'
  ```
- [ ] **Canonical tags on CMS pages and the home page.** Magento doesn't add these by default. Add them with an SEO extension or in your theme.
- [ ] **Paginated category pages** (`?p=2`) should have a **self-referencing canonical**, not one pointing to page 1, or products on later pages may not get indexed. Check what your setup outputs, because Magento's default category canonical removes the page parameter.
- [ ] **Configurable products:** set child simple products to **"Not Visible Individually"**, so they don't get their own indexable pages.
- [ ] **The same product on several store views** in the same language: use canonical tags or hreflang ([§10](#10-international-and-multi-store-seo)).
- [ ] **Sort, view and limit parameters** (`product_list_order`, `product_list_dir`, `product_list_limit`, `product_list_mode`) must not create indexable pages: canonicalize them and block them in robots.txt ([§5](#5-robotstxt)).

## 4. Layered navigation and faceted URLs

**Impact: 🔴 High.** This is the biggest SEO problem on most Magento stores. Every filter combination (`?color=red&size=m&price=10-20`) is a new URL, so one category can produce thousands of thin, duplicate pages that use up Google's crawl budget.

- [ ] **Decide which filters deserve their own pages.** A filter is worth indexing only if people search for it, for example "red dresses" or "Nike running shoes". Usually that's **brand** and sometimes **colour** or **type**, never price, size or sorting.
- [ ] **Turn valuable filter pages into real landing pages** with clean URLs, a unique title and H1, and a short description, using an SEO or layered navigation extension or a custom category.
- [ ] **Keep every other filter URL out of the index:**
  - Add `<meta name="robots" content="noindex,follow">` on filtered pages (this needs an extension or custom code), **or**
  - Block filter parameters in robots.txt so they aren't crawled.
  - Don't use both on the same URLs: Google can't see a noindex on a page that robots.txt blocks.
- [ ] **Don't let filter links multiply.** Consider adding `rel="nofollow"` to filter links, or loading filters with AJAX, so crawlers don't follow thousands of combinations.
- [ ] **Check how many filter URLs are indexed:** search `site:example.com inurl:?color=` and look at Search Console's Pages report.

## 5. robots.txt

**Impact: 🔴 High.** 📄 Ready-made file: [`examples/robots.txt`](examples/robots.txt)

- [ ] **Edit robots.txt in the admin:** Content → Design → Configuration → (website) → Search Engine Robots → **Edit custom instruction of robots.txt File** (`design/search_engine_robots/custom_instructions`). Make sure no physical `pub/robots.txt` file overrides it.
- [ ] **Block crawl traps:** search results (`/catalogsearch/`), cart, checkout, customer account, wishlist, product comparison, sort and limit parameters, and filter parameters that aren't landing pages.
- [ ] **Never block `/static/` or `/media/`.** Google needs CSS, JS and images to render pages and judge mobile usability.
- [ ] **Add your sitemap URL** (`Sitemap: https://example.com/sitemap.xml`). Magento adds it automatically when `sitemap/search_engines/submission_robots` is `1`.
- [ ] **Check for `Disallow: /`** after every deployment, the classic launch disaster.
- [ ] **Test it** with the robots.txt report in Google Search Console.

## 6. XML sitemap

**Impact: 🔴 High.** The sitemap tells search engines which URLs exist and when they changed.

- [ ] **Create a sitemap** under Marketing → SEO & Search → **Site Map** (for example `/sitemap.xml` in `pub/`).
- [ ] **Generate it automatically:**

  | Setting | Config path | Recommended |
  |---|---|---|
  | Enable automatic generation | `sitemap/generate/enabled` | `1` (daily) |
  | Add sitemap to robots.txt | `sitemap/search_engines/submission_robots` | `1` |
  | Include product images | `sitemap/product/image_include` | `all` |
  | Max URLs per file | `sitemap/limit/max_lines` | `50000` (the protocol limit) |

- [ ] **Include only indexable, canonical URLs** that return 200. No redirects, noindexed pages, disabled products, or "Not Visible Individually" products.
- [ ] **Separate sitemaps per store view** for multi-language stores.
- [ ] **Submit it** in Google Search Console and Bing Webmaster Tools, and watch the "Discovered vs indexed" counts.
- [ ] **Check that cron runs.** Without cron, the sitemap never updates.

## 7. Titles, meta and on-page content

**Impact: 🟠 Medium.**

- [ ] **Set templates as a fallback** for products with no hand-written meta (Stores → Configuration → Catalog → Catalog → **Product Fields Auto-Generation**):
  ```bash
  bin/magento config:set catalog/fields_masks/meta_title "{{name}}"
  bin/magento config:set catalog/fields_masks/meta_description "{{name}} {{description}}"
  ```
- [ ] **Set a site-wide title suffix** (Content → Design → Configuration → HTML Head → Page Title Suffix), for example ` | Store Name`. Keep titles around 50–60 characters.
- [ ] **Write unique titles and meta descriptions** for the most important categories and top-selling products. Templates are only a fallback.
- [ ] **Exactly one H1 per page:** the product name on product pages, the category name on category pages.
- [ ] **Add category descriptions** (100–300 useful words, above or below the product grid) for important categories. Empty category pages rank poorly.
- [ ] **Write unique product descriptions.** Manufacturer descriptions copied by hundreds of stores won't rank.
- [ ] **Turn on product reviews.** User-written content plus review stars in search results.
- [ ] **Don't fill the meta keywords field.** Google ignores it.

## 8. Structured data (Schema.org)

**Impact: 🔴 High.** Structured data gets you rich results (price, stock, star ratings) in Google and helps AI shopping assistants understand your products. Luma includes only basic, incomplete microdata. 📄 Ready-made file: [`examples/product-schema.jsonld`](examples/product-schema.jsonld)

- [ ] **Product (JSON-LD) on product pages** with `name`, `image`, `description`, `sku`, `gtin` (if you have them), `brand`, and `offers` (`price`, `priceCurrency`, `availability`, `url`). Add `aggregateRating` and `review` when you have reviews.
- [ ] **Merchant listing details:** `shippingDetails` and `hasMerchantReturnPolicy`, for better visibility in Google Shopping surfaces.
- [ ] **BreadcrumbList** on product and category pages.
- [ ] **Organization** (logo, social profiles, contact) and **WebSite** on the home page.
- [ ] **Only one Product block per page.** Remove Luma's microdata if you add JSON-LD, so the two don't conflict.
- [ ] **Keep structured data matching the visible page,** especially price and availability (including special prices and currencies).
- [ ] **Validate** with the [Rich Results Test](https://search.google.com/test/rich-results) and the [Schema Markup Validator](https://validator.schema.org/), and watch the "Merchant listings" and "Product snippets" reports in Search Console.

## 9. Out-of-stock and discontinued products

**Impact: 🟠 Medium.** Removing product pages wastes the rankings and links they've earned.

- [ ] **Temporarily out of stock → keep the page live** with `availability: OutOfStock` in structured data, a "notify me" option, and links to alternatives:
  ```bash
  bin/magento config:set cataloginventory/options/show_out_of_stock 1
  ```
- [ ] **Permanently discontinued → 301 redirect** to the closest replacement product or the parent category (Marketing → URL Rewrites). Don't simply disable the product, which leaves a 404.
- [ ] **No replacement and no traffic or links → 410 Gone** is fine.
- [ ] **Seasonal products:** keep the URL year-round and update the content, instead of creating a new URL each year.

## 10. International and multi-store SEO

**Impact: 🔴 High for multi-language or multi-country stores.**

- [ ] **One store view per language or country**, with its own URLs (subfolders like `/de/`, `/fr/`, or separate domains).
- [ ] **Add hreflang tags.** Magento doesn't output them by default, so use an extension or custom code. Each page should list every language version, including itself, plus `x-default`:
  ```html
  <link rel="alternate" hreflang="en-gb" href="https://example.com/uk/boots.html">
  <link rel="alternate" hreflang="de-de" href="https://example.com/de/stiefel.html">
  <link rel="alternate" hreflang="x-default" href="https://example.com/boots.html">
  ```
- [ ] **Translate URL keys, titles, meta and content** for each store view, not just the interface.
- [ ] **Don't auto-redirect by IP or browser language.** Googlebot crawls mostly from the US and would never see the other versions. Show a language suggestion banner instead.
- [ ] **One sitemap per store view**, with hreflang included in the sitemap or the HTML.
- [ ] **Same language, different country** (en-US vs en-GB): use hreflang so the pages aren't treated as duplicates.

## 11. Images

**Impact: 🟡 Low to medium.** It matters for Google Images and Shopping.

- [ ] **Descriptive alt text:** Magento uses the image label, or the product name if there's no label. Set meaningful labels for important images.
- [ ] **Descriptive file names** before upload, such as `black-leather-boots-side.jpg`, not `IMG_4021.jpg`.
- [ ] **Images in the sitemap** (`sitemap/product/image_include = all`).
- [ ] **Fast, modern formats** (WebP/AVIF) at the right sizes. See the [performance checklist](https://github.com/ckgiri/magento2-performance-checklist#11-images-and-media).

## 12. Page speed and Core Web Vitals

**Impact: 🟠 Medium.** Core Web Vitals are a ranking signal, and slow stores lose sales anyway.

- [ ] **Pass LCP, INP and CLS** for mobile users in Search Console's Core Web Vitals report.
- [ ] **Follow the [⚡ Magento 2 Performance Checklist](https://github.com/ckgiri/magento2-performance-checklist):** Varnish, Redis, OPcache, image optimization, JS bundling, and lightweight themes such as Hyvä.
- [ ] **Server-render important content** (product name, price, description, links). Don't rely on JavaScript to load it.

## 13. Internal linking and navigation

**Impact: 🟠 Medium.**

- [ ] **Clear category structure**, with every important category reachable within 3 clicks from the home page.
- [ ] **Breadcrumbs** on categories, products and CMS pages (`web/default/show_cms_breadcrumbs = 1`).
- [ ] **Related products, up-sells and cross-sells** set up, so product pages link to each other.
- [ ] **Links from category descriptions and blog content** to key categories and products.
- [ ] **No orphan pages:** every indexable page should be linked from somewhere, not only from the sitemap.
- [ ] **Crawlable menu links** (`<a href>`), not JavaScript-only navigation.

## 14. AI search and shopping feeds

**Impact: 🟠 Medium and growing.** Shoppers increasingly discover products through AI assistants and AI search answers.

- [ ] **Decide your AI crawler policy** in robots.txt. For example, allow search-oriented bots (`OAI-SearchBot`, `PerplexityBot`) for visibility, and decide separately on training crawlers (`GPTBot`, `Google-Extended`, `ClaudeBot`, `CCBot`).
- [ ] **Publish an `llms.txt`** ([llmstxt.org](https://llmstxt.org/)): a short Markdown summary of your store, key categories and policies for AI tools.
- [ ] **Complete structured data** ([§8](#8-structured-data-schemaorg)). AI shopping tools rely heavily on Product schema and feeds.
- [ ] **Keep a product feed in Google Merchant Center**, with correct GTINs, prices and availability. It powers free listings, Shopping, and AI shopping features.
- [ ] **Write clear, factual product content** (specs, sizes, materials, comparisons) that AI answers can quote.

## 15. Monitoring and Search Console

**Impact: 🟠 Medium.**

- [ ] **Verify every store view and domain** in [Google Search Console](https://search.google.com/search-console) and [Bing Webmaster Tools](https://www.bing.com/webmasters).
- [ ] **Check the Pages report weekly:** "Crawled – currently not indexed", "Duplicate without user-selected canonical", soft 404s, and "Blocked by robots.txt".
- [ ] **Watch Crawl Stats.** A crawl dominated by filter or sort URLs means layered navigation is leaking ([§4](#4-layered-navigation-and-faceted-urls)).
- [ ] **Analyze server logs** for Googlebot activity (which URLs it crawls, and how often).
- [ ] **Monitor 404s** and redirect valuable ones.
- [ ] **Crawl the site regularly** with Screaming Frog or a similar tool to catch broken links, redirect chains, missing canonicals and duplicate titles.
- [ ] **Track rankings and organic revenue** for key categories, not just traffic.

## 16. Migrations and replatforming

**Impact: 🔴 High.** A bad migration (Magento 1 → 2, another platform → Magento, a domain change or a URL structure change) can cut organic traffic by half.

- [ ] **Crawl and export every old URL** (crawler plus analytics plus Search Console plus backlinks) **before** the migration.
- [ ] **Map every old URL to its best new URL** with 301 redirects, one to one, not everything to the home page.
- [ ] **Keep URL keys and suffixes the same** where you can.
- [ ] **Move titles, meta descriptions and content** across, not just products.
- [ ] **Test redirects before launch** with a script that requests every old URL and checks for a 301 to the right target.
- [ ] **After launch:** submit the new sitemap, watch Search Console daily for 404s, and keep redirects for at least a year (ideally permanently).

## 17. Troubleshooting: symptom → fix

| Symptom | Likely cause | Fix |
|---|---|---|
| Whole site dropped from Google | `NOINDEX` or `Disallow: /` left over from staging | Check robots meta and robots.txt ([§1](#1-technical-foundation), [§5](#5-robotstxt)) |
| "Duplicate without user-selected canonical" | Canonical tags off; category path in product URLs | Turn on canonicals; `product_use_categories = 0` |
| Thousands of indexed `?color=` / `?price=` URLs | Layered navigation crawled and indexed | Noindex or block filters ([§4](#4-layered-navigation-and-faceted-urls)) |
| Products on page 2+ of categories not indexed | Paginated pages canonicalize to page 1 | Self-referencing canonicals on paginated pages |
| Rankings lost after renaming a product | URL changed without a redirect | `save_rewrites_history = 1` |
| No price or stars in search results | Missing or invalid Product schema | Add complete JSON-LD; validate ([§8](#8-structured-data-schemaorg)) |
| Wrong country version ranking | Missing hreflang, or IP redirects | Add hreflang; remove auto-redirects ([§10](#10-international-and-multi-store-seo)) |
| Sitemap out of date | Cron not running | Fix cron; turn on automatic generation |
| Soft 404s in Search Console | Empty categories, or missing pages returning 200 | Add products/content, or return 404/410 |
| Lots of 404s after a migration | Missing redirect map | Map old URLs to new with 301s ([§16](#16-migrations-and-replatforming)) |
| `url_rewrite` table with millions of rows | Category/product rewrites for every combination | `generate_category_product_rewrites = 0`, then regenerate |

## 18. Pre-launch checklist

- [ ] Production robots meta is `INDEX,FOLLOW`; staging is `NOINDEX` and behind a password
- [ ] robots.txt has no `Disallow: /`, blocks crawl traps, includes the sitemap
- [ ] One canonical host over HTTPS (301 from every variant)
- [ ] Search-engine-friendly URLs; short product URLs; redirects saved on URL key change
- [ ] Canonical tags on products, categories, CMS pages and the home page
- [ ] Layered navigation filter URLs noindexed or blocked
- [ ] XML sitemap generated by cron and submitted to Search Console and Bing
- [ ] Unique titles and meta for key pages; templates as a fallback; one H1 per page
- [ ] Product, BreadcrumbList and Organization JSON-LD, validated
- [ ] hreflang on multi-language stores; no IP-based redirects
- [ ] Out-of-stock pages live; 301 rules for discontinued products
- [ ] Core Web Vitals passing on mobile
- [ ] Redirect map tested (for migrations)
- [ ] Search Console, Bing Webmaster Tools and analytics set up

---

## 📁 Ready-made files

| File | What it is |
|---|---|
| [`examples/robots.txt`](examples/robots.txt) | A robots.txt tuned for Magento 2: blocks crawl traps, keeps static and media crawlable, AI crawler section |
| [`examples/product-schema.jsonld`](examples/product-schema.jsonld) | A complete Product JSON-LD template with offers, shipping, returns and reviews |
| [`scripts/m2-seo-audit.sh`](scripts/m2-seo-audit.sh) | An SEO audit script that uses only `curl` against any live store |

## ❓ FAQ

<details>
<summary><b>Do I need an SEO extension?</b></summary>

Magento covers the basics (canonicals, sitemaps, URL rewrites, meta templates). For hreflang, complete JSON-LD, noindex on layered navigation, CMS canonicals and filter landing pages, you'll need an extension or custom code. Pick one that's well maintained and doesn't slow down your pages.
</details>

<details>
<summary><b>Should product URLs include the category path?</b></summary>

Usually not. `/boots.html` is better than `/men/shoes/boots.html`, because a product in three categories would otherwise have three URLs. It also keeps URLs stable when you reorganize categories.
</details>

<details>
<summary><b>Should I block layered navigation in robots.txt or use noindex?</b></summary>

Use one or the other for the same URLs, not both. Use **noindex,follow** if filtered pages are already indexed and you want Google to drop them (it needs to crawl them to see the noindex). Use **robots.txt** to stop crawling of URLs that were never indexed and only waste crawl budget. Keep filters with search demand as indexable landing pages.
</details>

<details>
<summary><b>Does changing the URL suffix (.html) hurt SEO?</b></summary>

Changing it on a live store changes every URL. Avoid it. If you must, make sure every old URL 301-redirects to its new version.
</details>

<details>
<summary><b>Should I block AI crawlers?</b></summary>

It's a business decision. Blocking AI search bots can cost you visibility in AI answers and shopping assistants. Many stores allow search-oriented bots and decide separately on training crawlers. See the AI section in [`examples/robots.txt`](examples/robots.txt).
</details>

## 🧰 Tools

| Purpose | Tools |
|---|---|
| Search engine data | [Google Search Console](https://search.google.com/search-console), [Bing Webmaster Tools](https://www.bing.com/webmasters) |
| Crawling | [Screaming Frog SEO Spider](https://www.screamingfrog.co.uk/seo-spider/), Sitebulb |
| Structured data | [Rich Results Test](https://search.google.com/test/rich-results), [Schema Markup Validator](https://validator.schema.org/) |
| Speed | [PageSpeed Insights](https://pagespeed.web.dev/) |
| Shopping | [Google Merchant Center](https://merchants.google.com/) |
| Log analysis | Screaming Frog Log File Analyser, GoAccess |

## 📚 Further reading

- [Adobe Commerce: SEO and search](https://experienceleague.adobe.com/en/docs/commerce-admin/marketing/seo/seo-overview)
- [Google: Ecommerce SEO best practices](https://developers.google.com/search/docs/specialty/ecommerce)
- [Google: Faceted navigation](https://developers.google.com/search/docs/crawling-indexing/crawling-managing-faceted-navigation)
- [Google: Product structured data](https://developers.google.com/search/docs/appearance/structured-data/product)
- [Google: Localized versions (hreflang)](https://developers.google.com/search/docs/specialty/international/localized-versions)

## 🔗 Related checklists

- ⚡ [Magento 2 Performance Checklist](https://github.com/ckgiri/magento2-performance-checklist)
- 🔒 [Magento 2 Security Checklist](https://github.com/ckgiri/magento2-security-checklist)

---

## 🤝 Contributing

Corrections, new tips and real-world case studies are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md). Every tip should say **what**, **why**, and **how to verify it**.

## 📄 License

[MIT](LICENSE) © CK Giri

<p align="center">
  <b>If this checklist helped your store rank, please ⭐ star the repo</b> so other Magento developers can find it.
</p>
