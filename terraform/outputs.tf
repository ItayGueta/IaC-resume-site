output "pages_project_name" {
  description = "Cloudflare Pages project name"
  value       = cloudflare_pages_project.site.name
}

output "pages_subdomain" {
  description = "Auto-assigned Cloudflare Pages subdomain (*.pages.dev)"
  value       = cloudflare_pages_project.site.subdomain
}

output "production_url" {
  description = "Primary custom domain URL"
  value       = "https://${cloudflare_pages_domain.apex.domain}"
}
