#!/usr/bin/env bash
# Public diagnostics are nonblocking; static validation remains a separate required job.
set -u
domain="https://carolinadelacerda.com"
key_file="83a47ad2f49eed91fec95d2e5251b49d.txt"
echo "Current UTC: $(date -u +%FT%TZ)"
getent ahostsv4 carolinadelacerda.com | head -5 || true
mapfile -t urls < <(python3 -c 'import xml.etree.ElementTree as E; print("\n".join(n.text for n in E.parse("sitemap.xml").findall(".//{http://www.sitemaps.org/schemas/sitemap/0.9}loc")))')
failed=0
sitemap_failed=0
probe() {
  local url="$1" expected="$2" ua="${3:-CarolinaPortfolioAudit/1.0}" result status
  result=$(curl -A "$ua" --connect-timeout 6 --max-time 12 -sS -L -o /dev/null -w "http=%{http_code} redirect=%{num_redirects} total=%{time_total}s url=%{url_effective}" "$url" 2>&1)
  status=$?
  echo "$ua $url $result"
  if [[ "$status" -ne 0 || "$result" != "http=$expected "* ]]; then
    echo "WARNING: unexpected status for $url"
    failed=$((failed+1))
    return 1
  fi
}
for url in "${urls[@]}"; do probe "$url" 200 || sitemap_failed=$((sitemap_failed+1)); done
for path in robots.txt sitemap.xml llms.txt llms-full.txt agent.json ai-markdown-links.md assets/carolina-headshot.webp assets/social-preview.jpg assets/carolina-de-la-cerda-resume.pdf "$key_file"; do probe "$domain/$path" 200 || true; done
probe "$domain/nonexistent-audit-404-page/" 404 || true
for url in "http://carolinadelacerda.com/" "https://www.carolinadelacerda.com/"; do
  result=$(curl --connect-timeout 6 --max-time 12 -sS -L -o /dev/null -w "%{http_code} %{url_effective}" "$url" 2>&1)
  echo "Redirect $url => $result"
  if [[ "$result" != "200 $domain/" ]]; then failed=$((failed+1)); fi
done
for bot in Googlebot Bingbot OAI-SearchBot Claude-SearchBot PerplexityBot; do probe "$domain/" 200 "$bot" || true; done
echo "PUBLIC CHECKS FINISHED: $failed warning(s)."
# Submit only on the explicitly requested one-time discovery push. Do not re-submit on every run.
if [[ "${GITHUB_EVENT_NAME:-}" == push && "${GITHUB_RUN_ATTEMPT:-1}" == 1 && "$(git log -1 --format=%s)" == "Improve professional discovery and submit IndexNow once" ]]; then
  key=$(tr -d '\r\n' < "$key_file")
  livekey=$(curl -fsS --connect-timeout 6 --max-time 12 "$domain/$key_file" | tr -d '\r\n')
  if [[ "$sitemap_failed" != 0 || -z "$key" || "$key" != "$livekey" ]]; then
    echo "INDEXNOW NOT SUBMITTED: public key or sitemap URLs not ready."
  else
    payload=$(python3 -c 'import json,sys,xml.etree.ElementTree as E; print(json.dumps({"host":"carolinadelacerda.com","key":sys.argv[1],"keyLocation":sys.argv[2],"urlList":[n.text for n in E.parse("sitemap.xml").findall(".//{http://www.sitemaps.org/schemas/sitemap/0.9}loc")]}))' "$key" "$domain/$key_file")
    response=$(curl -sS --connect-timeout 10 --max-time 30 -o /tmp/indexnow-response.txt -w "%{http_code}" -H 'Content-Type: application/json; charset=utf-8' --data "$payload" https://api.indexnow.org/indexnow)
    echo "INDEXNOW SUBMISSION: HTTP $response for ${#urls[@]} URLs (200=received, 202=validation pending; neither means indexed)."
    cat /tmp/indexnow-response.txt 2>/dev/null || true
  fi
fi
exit 0
