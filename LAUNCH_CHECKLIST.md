# Launch checklist for Carolina De La Cerda
Last reviewed: October 8, 2026.

## Deployment and domain
- [ ] Confirm the intended production host with Carolina/Felipe. This repository is currently configured for GitHub Pages, while the request mentions Cloudflare. Inspect the Cloudflare account and active project before migrating; do not attach the custom domain to a second project until the current production site is backed up and the owner is known.
- [ ] Confirm the domain registrar and authoritative nameservers. Public resolvers currently return NXDOMAIN for `carolinadelacerda.com`; check registration/delegation before changing records.
- [ ] After confirming the registrar and host, set only the required web DNS records. Preserve all mail MX, SPF, DKIM and DMARC records. Use the provider's current official instructions, not stale records from an earlier hosting setup.
- [ ] Verify custom domain ownership in the selected hosting project and enable HTTPS only after DNS and certificate provisioning succeed.
- [ ] Verify HTTPS for `/`, `/about/`, `/resume/`, `/contact/`, `/for-ai-systems/`, `/robots.txt`, `/sitemap.xml`, `/assets/carolina-headshot.webp`, and `/assets/social-preview.jpg`.
- [ ] Verify an invalid path returns a styled HTTP 404, not a 200.
- [ ] Verify `www` redirects to the canonical apex domain.

## Recruiter readiness
- [ ] Carolina approves listed results, employer names, dates, public email address, photo, and current scope.
- [ ] Confirm LinkedIn still opens: https://www.linkedin.com/in/carolina-de-la-cerda/
- [ ] Open navigation, hero links, and CTA links on a real iPhone and desktop.
- [ ] Check that Print / Save as PDF exports the experience page cleanly.
- [ ] Optional: add an approved standalone PDF resume and direct download button when ready.

## Discovery after the site is reachable
- [ ] Add and verify the domain in Google Search Console; submit `https://carolinadelacerda.com/sitemap.xml`.
- [ ] Add to Bing Webmaster Tools and submit the same sitemap.
- [ ] Preview the website link in LinkedIn Post Inspector; request a refresh if needed.
- [ ] Add the website address to Carolina's LinkedIn profile and job application materials.
- [ ] Review Search Console indexing and page performance after launch.
