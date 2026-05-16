variable "aws_region" {
  description = "AWS region used for demo resources."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment label for tagging and naming."
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project name used in resource naming and tags."
  type        = string
  default     = "infraguard-ai-demo"
}

variable "allowed_cidr" {
  description = "CIDR range allowed to reach HTTPS endpoints in the demo security group."
  type        = string
  default     = "10.0.0.0/24"
}
