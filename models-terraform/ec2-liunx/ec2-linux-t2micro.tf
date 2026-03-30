/* 1. Conecta na AWS (us-east-2)
2. Procura a AMI oficial mais recente do Ubuntu 20.04
3. Cria uma EC2 t2.micro usando essa AMI */

#configurando o provedor AWS
provider "aws" {
    region = "us-east-2" 
}
#buscando imagem mais recente do ubuntu na AWS
data "aws_ami" "ubuntu" {
    most_recent = true
    owners = ["099720109477"] # id na canonical é quem publica o ubuntu na AWS

    filter {
        name = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
    }

    filter {
      name = "virtualization-type"
      values = ["hvm"] #somente imagens virtualizadas
    }
}
#criando grupo de recursos de acesso EC2 / SSH 
resource "aws_security_group" "ec2_ssh" {
  name        = "ec2-ssh-access"
  description = "Permite acesso SSH"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["colocar_meu_ip/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ec2-ssh-access"
    Environment = "Infra_terraform_portifólio"
  }
}

resource "aws_instance" "linux_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t2.micro"
  key_name               = "chave-ssh"
  vpc_security_group_ids = [aws_security_group.ec2_ssh.id]

  tags = {
    Name        = "Linux-com-Terraform"
    Environment = "Infra_terraform_portifólio"
  }
}