terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~>5.0"
    }
  }
}

provider "aws" {
    region = var.aws_region
}

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = "my-terraform-vpc"
    Environment = var.environment
  }
}


resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block =var.public_subnet_cidr

    tags = {
        Name = "my-terraform-public-subnet"
        Environment = var.environment
    }
  
}

resource "aws_subnet" "private_subnet"{
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_cidr

    tags = {
        Name = "my-terraform-private-subnet"
        Environment = var.environment
    }
}
  
resource "aws_internet_gateway" "igw"{
vpc_id = aws_vpc.main.id

tags = {
    Name = "my-terraform-igw"
    Environment = var.environment
  }

}


resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.main.id

    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
        Name = "public_route_table"
        Environment = var.environment
    }
  
}

resource "aws_route_table_association" "public_subnet_association" {
    subnet_id =  aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public_rt.id
}

resource "aws_security_group" "web_sg"{
    name = "web_sg"
    description = "Allow HTTP and SSH traffic"
    vpc_id = aws_vpc.main.id

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

}

resource "aws_s3_bucket" "my_bucket" {
  bucket = var.aws_s3_bucket

  tags = {
    Name = "my-terraform-bucket"
    Environment = var.environment
  }
  
}