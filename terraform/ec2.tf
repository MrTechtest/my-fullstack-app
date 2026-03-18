# 最新のUbuntuのイメージを探す設定
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# サーバー本体
resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro" # 無料枠対象のサイズ

  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name = "fullstack-app-server"
  }
}

# サーバーのパブリックIPを表示する設定
output "server_public_ip" {
  value = aws_instance.app_server.public_ip
}
