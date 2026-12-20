terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

# Download Nginx Docker Image
resource "docker_image" "nginx" {
  name = "nginx:latest"
}

# Create Nginx Container
resource "docker_container" "nginx_server" {
  name  = "nginx-server"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8000
  }
}