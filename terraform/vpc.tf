# vpc.tf
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "fullstack-app-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "ap-northeast-1a"

  tags = {
    Name = "fullstack-app-public-subnet"
  }
}


# インターネットゲートウェイ（VPCの玄関口）
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "fullstack-app-igw"
  }
}

# ルートテーブル（通信の行き先を決める案内板）
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0" # 全ての通信を
    gateway_id = aws_internet_gateway.main.id # インターネットゲートウェイへ飛ばす
  }

  tags = {
    Name = "fullstack-app-public-rt"
  }
}

# サブネットとルートテーブルの紐付け
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# セキュリティグループ（防火壁）
resource "aws_security_group" "app_sg" {
  name   = "fullstack-app-sg"
  vpc_id = aws_vpc.main.id

  # SSH接続（自分のPCから操作するため）
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # 本来は自分のIPだけに絞るのが安全ですが、まずはこれで
  }

  # HTTP接続（ブラウザでアプリを見るため）
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # 外への通信は全て許可
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

