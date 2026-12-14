variable "project" {
  type    = string
  default = "impactmesh"
}

variable "region" {
  description = "AWS region of the Amplify app (the site itself is served worldwide)."
  type        = string
  default     = "ap-south-1"
}

variable "backend_domain" {
  description = "HTTPS name of the backend website (output web_domain of the backend Terraform), e.g. 13-203-51-67.sslip.io."
  type        = string
}

variable "branch" {
  description = "Amplify branch name; it is the first part of the site address."
  type        = string
  default     = "main"
}
