#!/usr/bin/env bash
# m2-seo-audit.sh - outside-in SEO audit for Magento 2 / Adobe Commerce stores
# https://github.com/ckgiri/magento2-seo-checklist
#
# Usage:
#   bash m2-seo-audit.sh https://example.com [product-url] [category-url]
#
# Needs only curl. Sends a handful of GET requests; changes nothing.

set -u

BASE="${1:-}"
PRODUCT="${2:-}"
CATEGORY="${3:-}"
UA="Mozilla/5.0 (compatible; m2-seo-audit/1.0; +https://github.com/ckgiri/magento2-seo-checklist)"
PASS=0; WARN=0; FAIL=0

if [ -t 1 ]; then G=$'\e[32m'; Y=$'\e[33m'; R=$'\e[31m'; B=$'\e[1m'; N=$'\e[0m'; else G=; Y=; R=; B=; N=; fi
ok()    { echo "  ${G}[OK]${N}   $1"; PASS=$((PASS+1)); }
warn()  { echo "  ${Y}[WARN]${N} $1"; WARN=$((WARN+1)); }
bad()   { echo "  ${R}[FAIL]${N} $1"; FAIL=$((FAIL+1)); }
head_() { echo; echo "${B}$1${N}"; }

if [ -z "$BASE" ]; then
  echo "Usage: bash m2-seo-audit.sh https://example.com [product-url] [category-url]" >&2
  exit 1
fi
BASE="${BASE%/}"
HOST=$(echo "$BASE" | sed -E 's#^https?://##; s#/.*##')

command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }

status()   { curl -s -o /dev/null -A "$UA" -m 20 -w "%{http_code}" "$1"; }
redirect() { curl -s -o /dev/null -A "$UA" -m 20 -w "%{http_code} %{redirect_url}" "$1"; }
fetch()    { curl -s -A "$UA" -m 30 --compressed "$1"; }
headers()  { curl -s -I -A "$UA" -m 20 "$1"; }

# Check one HTML page: robots, canonical, title, description, h1, JSON-LD, hreflang
check_page() { # url label
  local url="$1" label="$2" html hdr title desc canon robots h1count jsonld
  head_ "$label: $url"
  local code; code=$(status "$url")
  if [ "$code" = "200" ]; then ok "HTTP 200"; else bad "HTTP $code"; return 1; fi
  html=$(fetch "$url")
  hdr=$(headers "$url")

  robots=$(echo "$html" | grep -ioE '<meta[^>]+name="robots"[^>]*>' | head -1)
  if echo "$robots" | grep -qi 'noindex'; then bad "Meta robots NOINDEX: $robots"; else ok "Indexable (meta robots: ${robots:-none})"; fi
  if echo "$hdr" | grep -qi '^x-robots-tag:.*noindex'; then bad "X-Robots-Tag header contains noindex"; fi

  canon=$(echo "$html" | grep -ioE '<link[^>]+rel="canonical"[^>]*>' | head -1 | grep -oE 'href="[^"]+"' | cut -d'"' -f2)
  if [ -n "$canon" ]; then
    if [ "${canon%/}" = "${url%/}" ]; then ok "Canonical points to itself"; else warn "Canonical points elsewhere: $canon"; fi
  else
    warn "No canonical tag"
  fi

  title=$(echo "$html" | tr '\n' ' ' | grep -ioE '<title[^>]*>[^<]*</title>' | head -1 | sed -E 's/<[^>]+>//g; s/^ +| +$//g')
  if [ -z "$title" ]; then bad "No <title>"; else
    local tl=${#title}
    if [ "$tl" -gt 65 ]; then warn "Title is $tl chars (aim for 50-60): $title"; elif [ "$tl" -lt 15 ]; then warn "Title is very short: $title"; else ok "Title ($tl chars): $title"; fi
  fi

  desc=$(echo "$html" | grep -ioE '<meta[^>]+name="description"[^>]*>' | head -1 | grep -oE 'content="[^"]*"' | cut -d'"' -f2)
  if [ -z "$desc" ]; then warn "No meta description"; else
    local dl=${#desc}
    if [ "$dl" -gt 170 ]; then warn "Meta description is $dl chars (aim for 120-160)"; else ok "Meta description ($dl chars)"; fi
  fi

  h1count=$(echo "$html" | grep -ioE '<h1[ >]' | wc -l | tr -d ' ')
  if [ "$h1count" = "1" ]; then ok "Exactly one H1"; else warn "$h1count H1 tags (aim for exactly one)"; fi

  jsonld=$(echo "$html" | grep -io 'application/ld+json' | wc -l | tr -d ' ')
  types=$(echo "$html" | grep -oE '"@type" *: *"[A-Za-z]+"' | sed -E 's/.*"([A-Za-z]+)"$/\1/' | sort -u | tr '\n' ' ')
  if [ "$jsonld" -gt 0 ]; then ok "JSON-LD blocks: $jsonld (types: ${types:-?})"; else warn "No JSON-LD structured data"; fi

  hreflang=$(echo "$html" | grep -ioE '<link[^>]+hreflang=' | wc -l | tr -d ' ')
  if [ "$hreflang" -gt 0 ]; then ok "hreflang tags: $hreflang"; else echo "  [INFO] No hreflang tags (fine for single-language stores)"; fi

  PAGE_HTML="$html"
}

if [ "$(status "$BASE/")" = "000" ]; then
  echo "Cannot reach $BASE (DNS, TLS or network error). Check the URL and your connection." >&2
  exit 2
fi

# ---------------------------------------------------------------- host and https
head_ "Host and HTTPS"
HTTP_URL="http://$HOST/"
read -r code loc <<<"$(redirect "$HTTP_URL")"
if [ "$code" = "301" ] && echo "$loc" | grep -q '^https://'; then ok "HTTP -> HTTPS 301 ($loc)"; else warn "http:// returns $code ${loc:-} (expected 301 to https)"; fi

case "$HOST" in
  www.*) ALT="${HOST#www.}" ;;
  *) ALT="www.$HOST" ;;
esac
read -r code loc <<<"$(redirect "https://$ALT/")"
if [ "$code" = "301" ]; then ok "https://$ALT redirects 301 -> $loc"
elif [ "$code" = "000" ]; then echo "  [INFO] https://$ALT does not resolve"
else warn "https://$ALT returns $code (should 301 to the main host)"; fi

read -r code loc <<<"$(redirect "$BASE/index.php/")"
if [ "$code" = "301" ] || [ "$code" = "404" ]; then ok "/index.php/ returns $code"; else warn "/index.php/ returns $code (duplicate home page; redirect it)"; fi

code=$(status "$BASE/this-page-should-not-exist-$RANDOM.html")
if [ "$code" = "404" ] || [ "$code" = "410" ]; then ok "Missing pages return $code"; else bad "Missing pages return $code (soft 404)"; fi

# ---------------------------------------------------------------- robots.txt
head_ "robots.txt"
ROBOTS=$(fetch "$BASE/robots.txt")
code=$(status "$BASE/robots.txt")
if [ "$code" != "200" ]; then bad "robots.txt returns $code"; else
  ok "robots.txt found"
  # 'Disallow: /' inside the "User-agent: *" group blocks the whole site
  if echo "$ROBOTS" | tr -d '\r' | awk '
      { l = tolower($0) }
      l ~ /^user-agent:/ { ua = l; sub(/^user-agent: */, "", ua); sub(/ *$/, "", ua)
                           if (!prev_ua) star = 0; if (ua == "*") star = 1; prev_ua = 1; next }
      { prev_ua = 0 }
      star && l ~ /^disallow: *\/ *$/ { found = 1 }
      END { exit !found }'; then
    bad "robots.txt has 'Disallow: /' for User-agent: * (whole site blocked)"
  else
    ok "Site not blocked for User-agent: *"
  fi
  if echo "$ROBOTS" | grep -qiE '^Disallow: */(static|media)/? *$'; then bad "robots.txt blocks /static/ or /media/ (Google can't render pages)"; fi
  if echo "$ROBOTS" | grep -qi '^Sitemap:'; then ok "Sitemap listed in robots.txt"; else warn "No Sitemap: line in robots.txt"; fi
  if echo "$ROBOTS" | grep -qi 'catalogsearch'; then ok "Internal search blocked"; else warn "/catalogsearch/ not blocked"; fi
  if echo "$ROBOTS" | grep -qi 'product_list_'; then ok "Sort/limit parameters blocked"; else warn "Sort/limit parameters (product_list_*) not blocked"; fi
fi

# ---------------------------------------------------------------- sitemap
head_ "XML sitemap"
SITEMAP=$(echo "$ROBOTS" | tr -d '\r' | grep -i '^Sitemap:' | head -1 | sed -E 's/^[Ss][Ii][Tt][Ee][Mm][Aa][Pp]: *//')
[ -z "$SITEMAP" ] && SITEMAP="$BASE/sitemap.xml"
code=$(status "$SITEMAP")
if [ "$code" = "200" ]; then
  SM=$(fetch "$SITEMAP")
  urls=$(echo "$SM" | grep -o '<loc>' | wc -l | tr -d ' ')
  if echo "$SM" | grep -q '<sitemapindex'; then ok "Sitemap index found: $SITEMAP ($urls sitemaps)"; else ok "Sitemap found: $SITEMAP ($urls URLs)"; fi
  if echo "$SM" | grep -q 'image:image'; then ok "Images included in sitemap"; else echo "  [INFO] No image entries (sitemap/product/image_include)"; fi
else
  bad "Sitemap $SITEMAP returns $code"
fi

# ---------------------------------------------------------------- pages
PAGE_HTML=""
check_page "$BASE/" "Home page"

if [ -n "$PRODUCT" ] && check_page "$PRODUCT" "Product page"; then
  if echo "$PAGE_HTML" | grep -q '"@type" *: *"Product"\|"@type" *: *"ProductGroup"'; then ok "Product JSON-LD present"; else warn "No Product JSON-LD (rich results need it)"; fi
  if echo "$PAGE_HTML" | grep -qi '"offers"'; then ok "Offers (price/availability) in structured data"; else warn "No offers in structured data"; fi
  if echo "$PAGE_HTML" | grep -qi 'BreadcrumbList'; then ok "BreadcrumbList present"; else warn "No BreadcrumbList structured data"; fi
fi

if [ -n "$CATEGORY" ] && check_page "$CATEGORY" "Category page"; then
  sep='?'; case "$CATEGORY" in *\?*) sep='&' ;; esac
  html=$(fetch "${CATEGORY}${sep}product_list_order=price")
  if echo "$html" | grep -ioE '<meta[^>]+name="robots"[^>]*>' | grep -qi noindex; then ok "Sorted URL is noindex"
  else
    canon=$(echo "$html" | grep -ioE '<link[^>]+rel="canonical"[^>]*>' | head -1 | grep -oE 'href="[^"]+"' | cut -d'"' -f2)
    if [ -n "$canon" ] && ! echo "$canon" | grep -q 'product_list_order'; then ok "Sorted URL canonicalizes to $canon"; else warn "Sorted URL (?product_list_order=) is indexable without a clean canonical"; fi
  fi
  html=$(fetch "${CATEGORY}${sep}p=2")
  canon=$(echo "$html" | grep -ioE '<link[^>]+rel="canonical"[^>]*>' | head -1 | grep -oE 'href="[^"]+"' | cut -d'"' -f2)
  if echo "$canon" | grep -q 'p=2'; then ok "Page 2 has a self-referencing canonical"; elif [ -n "$canon" ]; then warn "Page 2 canonical points to $canon (products on later pages may not be indexed)"; fi
fi

# ---------------------------------------------------------------- ai
head_ "AI search"
code=$(status "$BASE/llms.txt")
if [ "$code" = "200" ]; then ok "llms.txt found"; else echo "  [INFO] No /llms.txt (optional, see llmstxt.org)"; fi
for bot in GPTBot OAI-SearchBot ClaudeBot PerplexityBot Google-Extended CCBot; do
  if echo "$ROBOTS" | grep -qi "User-agent: *$bot"; then echo "  [INFO] robots.txt has rules for $bot"; fi
done

# ---------------------------------------------------------------- summary
echo
echo "${B}Summary:${N} ${G}$PASS ok${N}, ${Y}$WARN warnings${N}, ${R}$FAIL failures${N}"
echo "Details: https://github.com/ckgiri/magento2-seo-checklist"
