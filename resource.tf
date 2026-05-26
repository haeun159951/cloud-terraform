# resource "aws_instance" "myec2" {
#   ami           = "ami-0c55b159cbfafe1f0"
#   instance_type = "t3.micro"
#   # metadata - key-value pairs that can be used to organize and categorize resources. 
#   #They are useful for filtering and searching resources in the AWS console.
#   tags = {
#     Name = "EC2-Instance"    
#     }
# }