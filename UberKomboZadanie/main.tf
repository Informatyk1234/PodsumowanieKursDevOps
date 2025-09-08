terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

provider "docker" {}

resource "docker_image" "ngnix_image" {
  name = "nginx:alpine"
}
resource "docker_container" "nginx-local-terraform" {
  name = "nginx-local-terraform"
  image = docker_image.nginx_image.latest
 
  ports {
  internal = 80
  external = 8080
  }
  
  volumes {
host_path = "${path.module}/index.html"
container_path = "/usr/share/nginx/html/index.html"
}
}