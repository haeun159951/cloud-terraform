# terraform {
#   required_providers {
#     aws = {
#       source  = "hashicorp/aws"
#       version = "~> 5.0"
#     }
#   }
# }

# # provider - define which cloud providers or services terraform will interact with.
# provider "aws" {
#   region = "us-east-1"
# }

# # resoruces: describe the infrastracuture componets you want to create
# resource "aws_instance" "example" {
#   ami           = "ami-0c55b159cbfafe1f0"
#   instance_type = "t3.micro"
#   tags = {
#     Name = "EC2-Instance"    
#     }
# }

# # Variables help make your configuartion more flexible and reusable.
# variable "instance_type" {
#   description = "The type of instance to create"
#   default     = "t3.micro"
# }

# resource "aws_instance" "example" {
#   ami           = "ami-0c55b159cbfafe1f0"
#   instance_type = var.instance_type
#   tags = {
#     Name = "EC2-Instance"
#   }
# }

# # output specifiies the output values you want to retreive after applying your configuration.
# output "instance_id" {
#   description = "The ID of the created EC2 instance"
#   value       = aws_instance.example.id
# }