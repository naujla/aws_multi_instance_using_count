output "aws-linux" {
  value = [aws_instance.aws-linux[*].tags, aws_subnet.subnet[*].tags]  
}

output "ubuntu" {
  value = [aws_instance.ubuntu[*].tags, aws_subnet.subnet[*].tags]  
}