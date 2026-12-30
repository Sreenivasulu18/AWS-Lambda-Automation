variable "project"{
    default  = "roboshop"
}

variable "environment"{
    default = "dev"
}

variable "instnace_type" {
    default = "t3.micro"
}

variable "egress_from_port" {
    default = "0"
}

variable "egress_to_port" {
    default = "0"
}

variable "protocol" {
    type = string
    default = "-1"
}

variable "cidr_blocks" {
    type = list 
    default = ["0.0.0.0/0"]
}

variable "ingress_from_port" {
    default = "0"
}

variable "ingress_to_port" {
    default = "0"
}

variable "common_tags"{
    type  = map 
    default = {
        Terraform = "true"
        project  = "joindevops"
        environment = "dev"
    }
}

variable "alert_email"{
    type = string 
    description = "email address to send the alerts"
}