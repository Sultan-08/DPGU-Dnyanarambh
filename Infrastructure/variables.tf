variable "aws_region" {
  description = "AWS region for Dnyanarambh"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "dnyanarambh"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "attendance_portal_url" {
  description = "Attendance portal URL"
  type        = string
}

variable "email_host" {
  description = "SMTP server hostname"
  type        = string
}

variable "email_port" {
  description = "SMTP server port"
  type        = string
}

variable "email_from" {
  description = "Email sender display name and address"
  type        = string
}
