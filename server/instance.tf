resource "aws_key_pair" "ssh_from_personal_machine" {
  key_name   = "tf-mc-svr-ec2-key"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDEMqkvO+ssfNaBjaMJ1X0+3b8WWcjrWteiG3euZpUDyC6f83nJoGDW7xxnKFwSayFdjitaShaGAeMcAfnYAyybIUe5bK+BZ4vawcJRcQb+nFef9ZqFjCm4NuKCP1/Wg5dpp+GcNNG4l37Vw8Otb/FcDgPTy3py4Cr61vS4zxYknDp3UYgACahaWmZposBdYzxaNGTgqwzm2xY5sOpOW96K+QjCDtX9MOr+F3O96D4KQMkM+oZxyGDaLEMOYk3zWMO6xIP2qjqYqA7s8phPEfX5QvAv8wjPvlH32ivpVWKJnthbcHhxyxHlrmyB2vgl5plY9c5M4OXRKErnX3a4Qv1JL/ic+yU8NCMj+PAt3IKGidqEmW2XyJJoxXw80l3nTu7nIEK1fbR6pVrYBpuVsXvLltHRNjcxjxILIdEOmNrnlKTIFehPIaSsI8MtLMsTS4pu01ZQwJEX/SP9tctQ6RXyntwCqye5eQ7AxIXKfMRMCOb+JLUbcYxvljoEGfTf2yL278cQzp0DJbDJYrmGbu5pM1YHS7dqT9aoPeKT92YmKv6Xqd3Kj1EYLv5DFD5FRJho39TIDosQUqVOxZHRD8n4x/fO2ZM0CSwLYzkamJbiWRLRUGP3lpwR8XauGB8Jp9IQP7Ndq22QrISm9gzIzFN8hClYuSg2ug2CVLrhE/GltQ== tf-mc-svr-ec2-key"
}

resource "aws_instance" "mc_svr" {
  ami                    = data.aws_ami.mc_svr_ami.id
  instance_type          = "t4g.medium"
  subnet_id              = data.aws_subnet.default_subnet.id
  vpc_security_group_ids = [aws_security_group.mc_svr_tf_security_group.id]
  key_name               = aws_key_pair.ssh_from_personal_machine.key_name
  user_data              = <<-EOF
                              #!/bin/bash
                              # *** INSERT SERVER DOWNLOAD URL BELOW ***
                              # Do not add any spaces between your link and the "=", otherwise it won't work. EG: MINECRAFTSERVERURL=https://urlexample

                              MINECRAFTSERVERURL=https://piston-data.mojang.com/v1/objects/e6ec2f64e6080b9b5d9b471b291c33cc7f509733/server.jar


                              # Download Java
                              sudo yum install -y java-21-amazon-corretto-headless
                              # Install MC Java server in a directory we create
                              adduser minecraft
                              mkdir /opt/minecraft/
                              mkdir /opt/minecraft/server/
                              cd /opt/minecraft/server

                              # Download server jar file from Minecraft official website
                              wget $MINECRAFTSERVERURL

                              # Generate Minecraft server files and create script
                              chown -R minecraft:minecraft /opt/minecraft/
                              java -Xmx1300M -Xms1300M -jar server.jar nogui
                              sleep 40
                              sed -i 's/false/true/p' eula.txt
                              touch start
                              printf '#!/bin/bash\njava -Xmx1300M -Xms1300M -jar server.jar nogui\n' >> start
                              chmod +x start
                              sleep 1
                              touch stop
                              printf '#!/bin/bash\nkill -9 $(ps -ef | pgrep -f "java")' >> stop
                              chmod +x stop
                              sleep 1

                              # Create SystemD Script to run Minecraft server jar on reboot
                              cd /etc/systemd/system/
                              touch minecraft.service
                              printf '[Unit]\nDescription=Minecraft Server on start up\nWants=network-online.target\n[Service]\nUser=minecraft\nWorkingDirectory=/opt/minecraft/server\nExecStart=/opt/minecraft/server/start\nStandardInput=null\n[Install]\nWantedBy=multi-user.target' >> minecraft.service
                              sudo systemctl daemon-reload
                              sudo systemctl enable minecraft.service
                              sudo systemctl start minecraft.service

                              # End script
                              EOF

  user_data_replace_on_change = true

  tags = {
    Name = "Minecraft Server (Terraform)"
  }
}
# boto3 will give us the public IP address of the instance and the IP changes every time the instance is restarted.
# So there's no need to output the public IP address here.
# output "mc_svr_public_ip" {
#   value = aws_instance.mc_svr.public_ip
# }