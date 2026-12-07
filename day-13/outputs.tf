output "deployment_name" {
  value = terraform_data.deployment.output.name
}

output "environment" {
  value = terraform_data.deployment.output.environment
}

output "instance_count" {
  value = terraform_data.deployment.output.instance_count
}

output "project_id" {
  value = terraform_data.deployment.output.project_id
}
