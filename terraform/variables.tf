variable "project_name" {
  description = "Cloudflare Pages project name"
  type        = string
  default     = "resume-site"
}

variable "production_branch" {
  description = "Git branch treated as production by Cloudflare Pages"
  type        = string
  default     = "master"
}

variable "domain_name" {
  description = "Apex custom domain attached to the Pages project"
  type        = string
  default     = "itaygueta.com"
}

variable "enable_www" {
  description = "Also attach www.<domain_name> and manage its proxied CNAME record"
  type        = bool
  default     = true
}

variable "cf_api_token" {
  description = "Scoped Cloudflare API token (Pages: Edit, Zone DNS: Edit). Leave null to use CLOUDFLARE_API_TOKEN env var."
  type        = string
  default     = null
  sensitive   = true
}

variable "cloudflare_account_id" {
  description = "Cloudflare account ID that owns the Pages project"
  type        = string
}

variable "cloudflare_zone_id" {
  description = "Cloudflare zone ID for domain_name"
  type        = string
}
