# Cloud Infrastructure Environment Manager

## Project Overview

This is a beginner-friendly Terraform mini project that demonstrates how to manage different infrastructure environments using Infrastructure as Code (IaC).

The project uses Terraform's built-in `terraform_data` resource to simulate environment configurations locally without creating real AWS resources.

## Technologies Used

- Terraform
- HashiCorp Configuration Language (HCL)
- WSL Ubuntu
- Git and GitHub

## Features

- Configures development and production environments.
- Uses input variables and output values.
- Uses local values to organize configuration.
- Applies Terraform built-in functions such as `upper()`, `replace()`, and `contains()`.
- Implements input validation for environment names.
- Demonstrates Terraform plan, apply, and state management.

## Project Structure

```text
day-13/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
└── README.md
```

## Getting Started

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Format the configuration

```bash
terraform fmt
```

### 3. Validate the configuration

```bash
terraform validate
```

### 4. Create your local variables file

```bash
cp terraform.tfvars.example terraform.tfvars
```

### 5. Review the execution plan

```bash
terraform plan
```

### 6. Apply the configuration

```bash
terraform apply
```

### 7. View the outputs

```bash
terraform output
```

## Sample Configuration

```hcl
project_name   = "cloud-support"
environment    = "dev"
instance_count = 3
```

Supported environments: `dev`, `test`, and `prod`.

## Sample Output

```text
deployment_name = "CLOUD-SUPPORT-DEV"
environment     = "dev"
instance_count  = 3
project_id      = "cloud_support"
```

## Important Note

This is a local Terraform learning project. It uses the built-in `terraform_data` resource and does not provision actual AWS EC2 instances or other cloud infrastructure.

## Learning Outcome

Through this project, I practised Terraform variables, outputs, functions, local values, validation rules, execution plans, and infrastructure state management.
