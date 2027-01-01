# IaC-resume-site

This is my personal resume site ([itaygueta.com](https://itaygueta.com)), plus the infrastructure behind it.

It is built with [Hugo](https://gohugo.io/), provisioned with [Terraform](https://www.terraform.io/) on [Cloudflare Pages](https://pages.cloudflare.com/) (with remote state in Cloudflare R2), and deployed automatically via GitHub Actions and Wrangler.

## Evolution: v1 → v2 (Scope Change)

- **v1 (`v1-droplet-ansible` tag):** Originally built as a full VPS DevOps showcase: a DigitalOcean Ubuntu droplet provisioned with Terraform, hardened and configured with Ansible (Nginx, UFW, Certbot TLS, IP-allowlisted SSH, `deploy` user), and deployed over `rsync`. The complete v1 setup is preserved at the [`v1-droplet-ansible`](https://github.com/ItayGueta/IaC-resume-site/tree/v1-droplet-ansible) tag.
- **v2 (current):** After starting my studies, maintaining a Linux VPS, OS updates, and IP-allowlisted firewalls for a static resume site wasn't worth the ongoing time or monthly droplet bill. I intentionally scoped the hosting layer down to **Cloudflare Pages** while keeping **Terraform** and **GitHub Actions** in charge of infrastructure and deployments.

## Updating the CV or Site Copy

- **Update the CV:** Replace [`site/static/Itay_Gueta_CV.pdf`](site/static/Itay_Gueta_CV.pdf) and push to `master` (or upload directly in GitHub's web UI). No markdown edits needed; old `/Itay_Gueta_CV_2026.pdf` links redirect automatically via [`site/static/_redirects`](site/static/_redirects).
- **Edit site text:** All English and German copy lives in [`site/i18n/en.toml`](site/i18n/en.toml) and [`site/i18n/de.toml`](site/i18n/de.toml).
- **Preview locally:** Run `hugo server -s site` (or push to any non-`master` branch for an automatic `*.pages.dev` preview URL).

## Features

- **Infrastructure as code:** Cloudflare Pages project, custom domains (`itaygueta.com` and `www`), and proxied DNS managed in Terraform with Cloudflare R2 remote state.
- **Zero-server hosting:** Global edge CDN, automatic TLS, and $0/month runtime with no OS patching or SSH lockouts.
- **Automated CI/CD:** GitHub Actions builds Hugo once and publishes directly to Cloudflare Pages via `cloudflare/wrangler-action`.
- **Automatic branch previews:** Non-`master` branches deploy to isolated `*.pages.dev` preview URLs automatically.
- **Automated Terraform pipeline:** Pull requests run `fmt`, `validate`, and `plan`; merges to `master` apply changes automatically.

## Stack

- **Infrastructure as Code:** Terraform (`cloudflare/cloudflare` `~> 4.0`, R2 S3 backend with lockfile)
- **Hosting / DNS / CDN / TLS:** Cloudflare Pages + Cloudflare DNS
- **CI/CD:** GitHub Actions + Wrangler Direct Upload
- **Static Site Generator:** Hugo Extended (`0.148.2`)

## Project Structure

- `terraform/`: Cloudflare Pages project, custom domains, proxied CNAME records, and R2 remote backend config.
- `site/`: Hugo project (content, EN/DE i18n, custom layouts/CSS/JS, CV PDF, and Ananke theme).
- `.github/workflows/main.yml`: Hugo build and Wrangler Direct Upload deploy workflow.
- `.github/workflows/terraform.yml`: Terraform format, validate, plan, and apply workflow.

## Continuous Deployment

- **Site deploys (`.github/workflows/main.yml`):**
  - `master` → production (`https://itaygueta.com/`)
  - Other branches → Cloudflare Pages preview (`https://<branch>.resume-site-azd.pages.dev/`)
- **Infra changes (`.github/workflows/terraform.yml`):**
  - PRs touching `terraform/**` → `terraform plan`
  - Pushes to `master` (or manual dispatch) → `terraform apply`

Required GitHub Actions secrets:
- `CLOUDFLARE_API_TOKEN`: Cloudflare Pages Write (used by Wrangler)
- `TF_CLOUDFLARE_API_TOKEN`: Cloudflare Pages Write + Zone DNS Write (used by Terraform)
- `CLOUDFLARE_ACCOUNT_ID`: Cloudflare account ID
- `CLOUDFLARE_ZONE_ID`: Cloudflare zone ID for `itaygueta.com`
- `R2_STATE_BUCKET`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`: Cloudflare R2 remote state bucket and S3 credentials

## License

See [LICENSE](LICENSE).

## Author

[Itay Gueta](https://itaygueta.com)  
[github.com/ItayGueta](https://github.com/ItayGueta)

## Credits

This site uses the [Ananke theme](https://github.com/theNewDynamic/gohugo-theme-ananke) for Hugo, © theNewDynamic, licensed under the [MIT License](https://github.com/theNewDynamic/gohugo-theme-ananke/blob/master/LICENSE).  
The theme's LICENSE file is retained in the project as required.
