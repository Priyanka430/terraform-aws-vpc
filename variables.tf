variable "aws_region" {

    description = "AWS deploy to"
    type = string
    default = "eu-west-2"
  
}

variable "vpc_cidr_block"{
    description = "CIDR block for the VPC"
    type = string
    default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
    description = "CIDR block for the public subnet"
    type = string
    default = "10.0.1.0/24"
  
}
 
 variable "private_subnet_cidr" {
    description = "CIDR block for the private subnet"
    type = string
    default = "10.0.2.0/24"
   
 }

 variable "environment" {
    description = "Environment tag for resources"
    type = string
    default = "Practice"
   
 }


 variable "aws_s3_bucket" {
    description = "Name of the S3 bucket for Terraform state"
    type = string
    default = "priyanka-terraform-state-bucket"
   
 }