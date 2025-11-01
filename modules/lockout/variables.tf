variable "ami_id" {
  description = "The ID of the AMI to use for the instance."
  type        = string
}

variable "instance_size" {
  description = "The size of the instance to be created."
  type        = string
}

variable "default_subnet_id" {
  description = "The ID of the default subnet to use for the instance."
  type        = string
}

variable "ssh_key" {
  description = "The name of the SSH key pair to use for the instance."
  type        = string
}

variable "ssh_ip_allowed_ips" {
  description = "A list of IP addresses allowed to SSH into the instance."
  type        = list(string)
}

variable "minecraft_ips" {
  description = "A list of IP addresses allowed to connect to the Minecraft server."
  type        = list(string)
}

variable "environment" {
  description = "The environment in which a resource is being created (e.g., dev, prod)."
  type        = string
}

variable "default_vpc_id" {
  description = "The ID of the default VPC."
  type        = string
}

variable "minecraft_server_download_url" {
  description = "The URL to download the Minecraft server jar."
  type        = string
}