terraform {
  # Remote state stored in Cloudflare R2 via its S3-compatible API.
  # Supply bucket via `-backend-config="bucket=<bucket-name>"` and set:
  #   AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, AWS_ENDPOINT_URL_S3
  backend "s3" {
    key                         = "resume-site/terraform.tfstate"
    region                      = "auto"
    use_lockfile                = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
    use_path_style              = true
  }
}
