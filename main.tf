// Create a folder named Terraform-Experiment and open it in VS Code along with DockerDesktop.
// Create a file named main.tf and add the following configuration.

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

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "nginx_server" {
  name  = "nginx-server"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8000
  }
}

// Open the VS Code terminal and run: terraform init

// Run: terraform apply
// Type: yes
// Open http://localhost:8000 in a browser.

// Change external = 8000 to external = 8070 in main.tf.
// Run: terraform apply
// Type: yes
// Open http://localhost:8070 in a browser.

// Run: terraform destroy
// Type: yes
