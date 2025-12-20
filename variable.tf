variable "credentials_file" {
  description = "Path to the GCP credentials JSON file"
  type        = string
  default     = "key.json"
}
variable "project_id" {
  type = string
  default = "terraformtraining-461819"
}
variable "zone" {
  description = "zone of the vm"
  type = string
  default = "us-central1-a"
}