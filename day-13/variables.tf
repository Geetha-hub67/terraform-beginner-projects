variable "project_name" {
  description = "Name of the cloud project"
  type        = string
  default     = "cloud-support"
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition = contains(
      ["dev", "test", "prod"],
      var.environment
    )

    error_message = "Environment must be dev, test, or prod."
  }
}

variable "instance_count" {
  description = "Number of instances"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count > 0
    error_message = "Instance count must be greater than zero."
  }
}
