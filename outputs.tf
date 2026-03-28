output "vpc_id" {

    description = "ID of the VPC created"
    value = aws_vpc.main.id
  
}

output "public_subnet_id" {
    description = "ID of the public subnet created"
    value = aws_subnet.public_subnet.id
  
}

output "security_group_id" {
    description = "ID of the security group created"
    value = aws_security_group.web_sg.id
}