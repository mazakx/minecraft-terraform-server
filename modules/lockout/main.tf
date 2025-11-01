resource "aws_instance" "mc_svr" {
  ami                    = var.ami_id
  instance_type          = var.instance_size
  subnet_id              = var.default_subnet_id
  vpc_security_group_ids = [aws_security_group.mc_svr_tf_security_group.id]
  key_name               = var.ssh_key
  user_data = templatefile("${path.module}/setup_script.sh", {
    mc_server_download_url = var.minecraft_server_download_url
  })

  user_data_replace_on_change = true

  tags = {
    Name = "Minecraft Lockout Server (TF - ${var.environment})"
  }
}

locals {
  minecraft_allowed_ips = compact(concat(var.ssh_ip_allowed_ips, var.minecraft_ips))
}

resource "aws_security_group" "mc_lockout_svr_tf_security_group" {
  name        = "Minecraft Server Security Group (TF - ${var.environment})"
  description = "Terraform deployed Security Group with ports open for Minecraft Server & SSH - ${var.environment}"
  vpc_id      = var.default_vpc_id

  ingress {
    description = "Allow Minecraft clients to connect"
    from_port   = 25565
    to_port     = 25565
    protocol    = "tcp"
    cidr_blocks = local.minecraft_allowed_ips
  }

  ingress {
    description = "Allow AWS instance connect access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["3.8.37.24/29"] # allows AWS instance connect in the eu-west-2 region change as per your region
  }

  ingress {
    description = "Allow SSH access from my public IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_ip_allowed_ips
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}