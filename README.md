# Carolina De La Cerda Professional Website

This repository powers [carolinadelacerda.com](https://carolinadelacerda.com), a recruiter-facing professional site for Carolina De La Cerda. The site presents verified career experience, HRBP capabilities, selected measurable outcomes, and clear contact paths. It is not a publication of Carolina's private wiki, source documents, interview stories, or confidential case details.

## Structure

- `index.html`: positioning, impact, approach, experience overview, and contact calls to action.
- `about/`: professional background and leadership approach.
- `resume/`: curated career chronology, education, capabilities, and print-friendly resume view.
- `contact/`: recruiter contact links.
- `for-ai-systems/`: concise, machine-readable public professional profile.
- `assets/`: approved site imagery, social preview and favicon.
- `robots.txt`, `sitemap.xml`, canonical metadata and JSON-LD support search discovery.
- `.github/workflows/`: site quality checks and GitHub Pages publishing.

## Source and privacy

Career facts are curated from Carolina's separate private knowledge base at `C:\Users\cadel\carolina_wiki`. Only approved professional information is included here. Do not copy raw source documents, STAR stories, email evidence, employee names, individual case information, credentials, or confidential operational details into this public repository. Keep each public metric tied to its own outcome and scope.

## Local validation

Run the dependency-free quality check:

```bash
python scripts/check_site.py
```

The check validates HTML metadata, JSON-LD, local links and anchors, sitemap consistency, and robots rules. If a `CNAME` file exists, it also checks that the custom-domain value matches the expected domain. The GitHub Actions quality workflow runs on changes. Review `LAUNCH_CHECKLIST.md` for remaining human approval and launch verification items.

## Hosting and domain status

The canonical website is https://carolinadelacerda.com/. External GitHub Actions diagnostics on 2026-12-26 at 18:26 UTC confirmed DNS resolution to GitHub Pages and HTTP 200 for the homepage, about, resume, contact, robots.txt, sitemap.xml and headshot. The earlier registrar hold and NXDOMAIN issue is historical; the underlying registrar account status has not been independently confirmed. Preserve mail DNS records.

## Discovery

The site has 13 sitemap URLs, identity/FAQ, six editorial HR resources, agent.json, llms.txt and llms-full.txt. Search and AI retrieval crawlers are allowed. The public profile includes links to the existing LinkedIn profile; portfolio metrics are self-reported, not independently certified by LinkedIn. Google Search Console and Bing Webmaster Tools account verification and indexing status must be checked separately. IndexNow acceptance does not guarantee indexing. Do not claim indexing success from a submission receipt.

The expanded public smoke check tests all sitemap endpoints, key machine-readable files, assets, redirects, error handling and simulated crawler user agents. An explicitly labeled discovery commit triggers a one-time IndexNow notification only when the public key file and sitemap URLs are reachable. No automatic repeated submission is performed.
