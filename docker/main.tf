# This file is the main entry point
#
# LET'S TRY SETTING UP MULTIPLE DOCKER CONTAINERS IN THIS TERRAFORM CONFIG FILE 
#
#
#
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
  }
  required_version = "~> 1.14.0"
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

# Pull docker image
# UBUNTU LINUX
resource "docker_image" "ujuntu" {
  name = "ubuntu:latest"
}
# ALPINE LINUX
resource "docker_image" "alpine" {
  name = "alpine:latest"
}
# MYSQL
resource "docker_image" "mayskyuuel" {
  name = "mysql:latest"
}

# Create container from image
# UBUNTU LINUX
resource "docker_container" "ubuntu-container" {
  image   = docker_image.ujuntu.image_id
  name    = "ubuntuuu"
  command = ["sleep", "infinity"]
}
# ALPINE LINUX
resource "docker_container" "alpine-container" {
  image   = docker_image.alpine.image_id
  name    = "alpineee"
  command = ["sleep", "infinity"]
}
# MYSQL
resource "docker_container" "mysql-container" {
  image = docker_image.mayskyuuel.image_id
  name  = "mysqlll-container"
}
