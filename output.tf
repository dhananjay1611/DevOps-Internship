output "container_id" {
    description = "The ID of the Docker container"
    value = docker_container.web.id
  
}
output "container_name" {
    description = "The name of the Docker container"
    value = docker_container.web.name
  
}
output "container_ports" {
    description = "The ports mapped to the Docker container"
    value = docker_container.web.ports
  
}