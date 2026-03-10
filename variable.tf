variable "vpc" {
  default = "10.0.0.0/16" 
}

variable "subnet_configs" {
  type = list(object({
    name = string
    cidr = string
  }))
  default = [
    { name = "subnet-a", cidr = "10.0.1.0/24" },
    { name = "subnet-b", cidr = "10.0.2.0/24" }
  ]
}


variable "instance_configs" {
  type = list(object({
    hostname = string
    count = number
    ami = string
    instance_type = string
  }))
  default = [
    { hostname = "aws-linux", count = 2,  ami = "ami-02dfbd4ff395f2a1b", instance_type = "t3.micro"},
    { hostname = "ubuntu", count = 2, ami = "ami-0b6c6ebed2801a5cb", instance_type = "t2.micro"}
  ]
}

variable "num-instance" {
  type = list(number)
  default = [ 4, 2 ]
}
