# Launch checklist for Carolina De La Cerda
Last reviewed: October 8, 2026.

## Deployment and domain
- [x] Restore public site access on GitHub Pages: `https://fpostigog88.github.io/carolina-delacerda/` (verified HTTP 200).
- [ ] Clear the `client hold` status with the registrar. Current RDAP identifies IONOS SE and `NS1/2/3.LIVEDNS.CO.UK`; public DNS for apex and `www` currently returns NXDOMAIN. Exact hold reason is not visible from RDAP.
- [ ] After the registrar clears the hold, confirm authoritative DNS and the intended production host with Carolina/Felipe. This repository was previously configured for GitHub Pages; Cloudflare credentials/project are not configured here. Do not attach the custom domain to a second project until the current production owner and rollback state are verified.
- [ ] Configure only the required web DNS records for the selected host. Preserve all mail MX, SPF, DKIM and DMARC records.
- [ ] Reattach `carolinadelacerda.com` in the selected hosting project and restore the repo CNAME only after DNS is active and verified.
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

## December 26 discovery update
- [x] Add identity and visible FAQ, alternate name, six linked editorial HR resources, article markup and structured JSON profile.
- [x] Reconcile current website scope with latest profile: approximately 700 FTE plus contingent workers; 75% reduction in escalations and risk.
- [ ] Verify custom-domain DNS and HTTPS; current direct DNS check failed.
- [x] Replace standalone resume PDF with updated two-page export; both pages visually checked and uploaded PDF blob hash verified.
- [ ] Verify live page rendering, link preview, search indexing and external AI retrieval after deployment.
