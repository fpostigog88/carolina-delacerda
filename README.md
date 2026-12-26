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

The public site is currently published at [https://fpostigog88.github.io/carolina-delacerda/](https://fpostigog88.github.io/carolina-delacerda/). The `carolinadelacerda.com` custom-domain binding was detached from GitHub Pages because the hostname was not resolving. RDAP currently reports registrar `IONOS SE`, nameservers `NS1.LIVEDNS.CO.UK`, `NS2.LIVEDNS.CO.UK`, and `NS3.LIVEDNS.CO.UK`, plus the `client hold` status; Google and Cloudflare public DNS both return NXDOMAIN. The exact reason for the hold is not visible from public RDAP, so the registrant must resolve it with the registrar (likely account/registrant verification or another registrar action, not confirmed here). After the hold is cleared and DNS resolves, reattach the custom domain to the intended host and restore the matching CNAME; preserve all mail records. The optional Cloudflare Pages workflow is manual and has no Cloudflare credentials configured in this environment, so Cloudflare is not the current production host.

## Discovery update (2026-12-26)

The public profile now includes `who-is-carolina/`, `articles/` (six editorial HR resources), `agent.json`, and updated machine-readable files. The domain's DNS was not resolving during the December 26 check; current registrar status needs confirmation. Do not change email DNS records. A custom agent JSON is provided as a convenience, not a search-engine or AI indexing standard. Search Console, Bing Webmaster Tools and LinkedIn changes require owner access.
