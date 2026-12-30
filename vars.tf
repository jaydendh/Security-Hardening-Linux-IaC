variable "yourname" {
  description = "name of project"
  type        = string
}

variable "location" {
  description = "location of project"
  type        = string
}

variable "admin_username" {
  description = "admin username for the virtual machine"
  type        = string
}

variable "admin_password" {
  description = "admin password for the virtual machine"
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.admin_password) >= 12
    error_message = "Set admin_password to at least 12 characters. The pipeline reads it from the TF_VAR_ADMIN_PASSWORD repository secret."
  }
}

