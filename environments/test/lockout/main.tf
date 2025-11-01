resource "aws_key_pair" "test_key" {
  key_name   = # "your-key-name"
  public_key = # file("${path.module}/path/to/your/public/key.pub")
}

module "test_minecraft_server" {
  source      = "../../../modules/lockout"
  environment = "test"
  # The following parameters are for the instance in the test environment
  ami_id                        = data.aws_ami.mc_svr_ami.id
  instance_size                 = "c7g.xlarge"
  default_subnet_id             = data.aws_subnet.default_subnet.id
  ssh_key                       = aws_key_pair.test_key.key_name
  minecraft_server_download_url = "https://maven.minecraftforge.net/net/minecraftforge/forge/1.19-41.1.0/forge-1.19-41.1.0-installer.jar"
  # These parameters are for the security group
  ssh_ip_allowed_ips = var.ssh_ip_allowed_ips
  minecraft_ips      = var.minecraft_ips
  default_vpc_id     = data.aws_vpc.default_vpc.id
}