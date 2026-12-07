provider "google" {
  project = "security-architect-lab"
  region  = "us-central1"
  zone    = "us-central1-a"
}

module "zero_trust_proxy" {
  source = "./terraform/modules/zero-trust-proxy"
}
