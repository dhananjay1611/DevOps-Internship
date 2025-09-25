variable "image_name" {
    description = "Docker image to pull"
    type = string
    default = "nginx:stable"
  
}
variable "container_name" {
    description = "Name of the Docker container"
    type = string
    default = "terraform-nginx"
  
}

