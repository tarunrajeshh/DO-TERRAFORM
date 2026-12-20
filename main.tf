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

// 1. Run terraform init.

// 2. Run terraform apply and type yes.
//    Open http://localhost:8000.

// 3. Change external port from 8000 to 8070.
//    Run terraform apply and type yes.
//    Open http://localhost:8070.

// 4. Run terraform destroy and type yes.
