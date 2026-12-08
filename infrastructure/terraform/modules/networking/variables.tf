variable "environment" {
  type        = string
  description = "Deployment environment, such as dev or prod."

}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the main VPC."
}

variable "project_name" {
  description = "Name of the project used for resource tagging."
  type        = string
}

variable "availability_zones" {
  description = "Availability Zones used by the networking module."
  type        = list(string)
}


variable "public_subnet_cidrs" {
  description = "CIDR ranges for public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR ranges for private subnets."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "database_subnet_cidrs" {
  description = "CIDR ranges for private database subnets."
  type        = list(string)
  default     = ["10.0.21.0/24", "10.0.22.0/24"]
}