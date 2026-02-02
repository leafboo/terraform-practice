# This file is the main entry point
#
terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0" # Pessimistic version control - only allows minor updates (2.1 is allowed but 3.0 is not)
    }
  }
  required_version = "~> 1.14.0"
}


provider "digitalocean" {
  token = var.digital_ocean_token
}

resource "digitalocean_droplet" "web" {
  image  = "debian-12-x64"
  name   = "trying-terraform"
  region = "nyc2"
  size   = "s-1vcpu-2gb-amd"
}
