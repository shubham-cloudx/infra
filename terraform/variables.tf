variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "aws-cicd-demo"
}

variable "repository_name" {
  description = "Name of the CodeCommit repository"
  type        = string
  default     = "sample-web-app"
}

variable "application_name" {
  description = "Name of the application for CodeDeploy"
  type        = string
  default     = "sample-web-app"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "EC2 Key Pair name (must exist in AWS)"
  type        = string
  default     = ""
}

variable "allowed_cidrs" {
  description = "CIDR blocks allowed to access the application"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "notification_email" {
  description = "Email address for deployment notifications (optional)"
  type        = string
  default     = ""
}