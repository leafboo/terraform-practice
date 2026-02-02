terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 3.0" # Pessimistic version control - only allows minor updates (2.1 is allowed but 3.0 is not)
    }
  }
}

variable "do_token" {}

provider "digitalocean" {
  token = var.do_token
}
