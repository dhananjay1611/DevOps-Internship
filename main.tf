terraform{
    required_providers {
      docker = {
        source = "kreuzwerker/docker"
        version = "3.0.0"
      }
    }
}
provider "docker" {
    host = "npipe:////./pipe/docker_engine"

}
resource "docker_image" "nginx" {
    name = var.image_name
  
}
resource "docker_container" "web" {
    name = var.container_name
    image = docker_image.nginx.name

    ports {
        internal = 80
        external = 8080
    }

    env = [
        "ENV=Production"

    ]
    restart = "on-failure"
  
}