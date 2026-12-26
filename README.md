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

Career facts are curated from Carolina's separate private knowledge base at `C:\Users\cadel\carolina_wiki`. Only approved professional information is included here. Do not copy raw source documents, STAR stories, email evidence, employee names, sensitive case details, credentials, or internal operational data into this public repository. In particular, do not include unresolved ER case counts or unsupported claims. Current public metrics are individually sourced and should not be combined into a single project or denominator.

## Local validation

Run the dependency-free quality check:

```bash
python scripts/check_site.py
```

The check validates HTML metadata, JSON-LD, local links and anchors, sitemap consistency, robots rules and the custom-domain file. The GitHub Actions quality workflow runs on changes. Review `LAUNCH_CHECKLIST.md` for remaining human approval and launch verification items.

## Hosting and domain status

The repository is configured for GitHub Pages (`CNAME` is `carolinadelacerda.com`, with existing Pages deployment workflow). The optional Cloudflare Pages workflow is manual and currently fails closed when Cloudflare credentials are absent. Do not assume Cloudflare is serving production solely because it was requested: inspect the actual Cloudflare account/project, domain DNS and current deployment before migrating or attaching the custom domain. Never attach a domain already owned by another Pages project without an explicit backup and migration plan.

As of the last DNS check, public resolvers returned `Non-existent domain` for `carolinadelacerda.com`; the site was not reachable at its custom hostname. Do not change or delete registrar/DNS records based on guesses. Confirm registrar, authoritative nameservers, and current intended hosting path first. Preserve mail MX/TXT records during any future web-DNS work.
