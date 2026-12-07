terraform {
  required_version = ">= 1.0"
}

locals {
  deployment_name = "${var.project_name}-${var.environment}"

  deployment_details = {
    name           = upper(local.deployment_name)
    environment    = var.environment
    instance_count = var.instance_count
    project_id     = replace(var.project_name, "-", "_")
  }
}

resource "terraform_data" "deployment" {
  input = local.deployment_details
}
