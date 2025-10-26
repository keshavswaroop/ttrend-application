locals {
  instances = {
    ansible = "Ansible"
    master = "Jenkins-Master"
    slave = "Jenknis-Slave"
  }
}

resource "aws_instance" "my_instance" {
  for_each = local.instances
  ami           = "ami-0a716d3f3b16d290c"
  instance_type = "t3.micro"
  key_name = "cicd"
#   vpc_security_group_ids = [ aws_security_group.cicd_sg.id ]
  security_groups = [aws_security_group.cicd_sg.name]
  
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }
  tags = {
    Name = each.value
  }
}

resource "aws_default_vpc" "vpc" {
  tags = {
    Name = "Default VPC"
  }
}
resource "aws_security_group" "cicd_sg" {
  name        = "CICD_Security_Group"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.vpc.id


  ingress {
    protocol  = "tcp"
    from_port = 22
    to_port   = 22
    cidr_blocks = ["0.0.0.0/0"]
    description = "Enabling SSH"
  }

    ingress {
    protocol  = "tcp"
    from_port = 8080
    to_port   = 8080
    cidr_blocks = ["0.0.0.0/0"]
    description = "Enabling Jenkins"
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound rules"
  }
}

