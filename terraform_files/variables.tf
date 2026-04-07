variable "region" {
    description = "The aws region to create resources"
    default = "us-east-1"
    type = string
}
variable "vpc_cidr" {
    description = "The CIDR block for the vpc"
    default = "10.0.0.0/16"
    type = string
}
variable "public_subnet_cidr" {
    description = "The CIDR block for the public subnet"
    default = "10.0.1.0/24"
    type = string
}
variable "private_subnet_cidr" {
    description = "The CIDR block for the private subnet"
    default = "10.0.2.0/24"
    type = string
}
variable "instance_type" {
    description = "The instance type for the ec2 instance"
    default = "t2.micro"
    type = string
}
variable "key_name" {
    description = "The name of the key will be used by ec2 instance"
    default = "my-key"
    type = string
}
variable "my_ip" {
    description = "My IP address to allow SSH access to the EC2 instance"
    default = "my_ip"
    type = string
}
variable "ami_id" {
    description = "The AMI ID for the EC2 instance"
    default = "ami_id"
    type = string
}
variable "tags" {
    description = "A map of tags to assign to the resources"
    default = {
        Name = "Mern_Assignment"
        Owner = "Your Name"
        Batch = "Your Batch"
    }
    type = map(string)
}