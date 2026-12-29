variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "ap-south-1"
}

variable "name_prefix" {
  description = "Prefix used for resource names and tags."
  type        = string
  default     = "mumbai-lab"
}

variable "vpc_cidr" {
  description = "CIDR range for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR ranges for the three public subnets, in availability-zone order."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]

  validation {
    condition = (
      length(var.public_subnet_cidrs) == 3 &&
      alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "Provide exactly three valid IPv4 CIDR ranges for the public subnets."
  }
}

variable "instance_type" {
  description = "EC2 instance type used for both instances."
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair, required for Windows password decryption and Linux access."
  type        = string
}

variable "rdp_port" {
  description = "Windows Remote Desktop port. Windows Server uses 3389 by default."
  type        = number
  default     = 3389

  validation {
    condition     = var.rdp_port >= 1 && var.rdp_port <= 65535
    error_message = "rdp_port must be between 1 and 65535."
  }
}

variable "rdp_allowed_cidr" {
  description = "Source CIDR allowed to connect to Windows Remote Desktop. Use a trusted IP with /32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.rdp_allowed_cidr))
    error_message = "rdp_allowed_cidr must be a valid IPv4 CIDR, preferably your public IP with /32."
  }
}
