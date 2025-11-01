variable "ssh_ip_allowed_ips" {
  description = "List of IPs allowed to SSH into the server"
  type        = list(string)
}

variable "minecraft_ips" {
  description = "List of IPs allowed to connect to the Minecraft server"
  type        = list(string)
}