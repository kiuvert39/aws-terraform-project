variable "region" {
  type        = string
  description = "Aws region"
  default     = "eu-west-1"
}

variable "vpc_cidr" {
  type        = string
  description = "vpc cidr block"

}

variable "project_name" {
  description = "project name "
  type        = string
}

variable "environment" {
  description = "project enviroment"
  type        = string
}