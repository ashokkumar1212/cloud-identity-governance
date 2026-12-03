provider "google" {
  # If you have a default project set in gcloud, it uses it automatically
  region = "us-central1"
  zone   = "us-central1-a"
}

module "zero_trust_proxy" {
  source = "./terraform/modules/zero-trust-proxy"
}
