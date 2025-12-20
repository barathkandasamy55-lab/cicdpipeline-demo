variable "zone" {
  description = "zone of the vm"
  type = string
  default = "us-central1-a"
}
variable "instance_name" {
  type =string
  default = "barath-demo"
}
variable "machine_type" {
  type = string
  default = "t2.micro"
}

variable "enable_http" {
  description = "Set to true to allow HTTP traffic (port 80)"
  type        = bool
  default     = true
}