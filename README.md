# AWS EFS Terraform Module

[![Terraform Registry](https://img.shields.io/badge/Terraform%20Registry-gebalamariusz%2Fefs%2Faws-blue?logo=terraform)](https://registry.terraform.io/modules/gebalamariusz/efs/aws)
[![CI](https://github.com/gebalamariusz/terraform-aws-efs/actions/workflows/ci.yml/badge.svg)](https://github.com/gebalamariusz/terraform-aws-efs/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/gebalamariusz/terraform-aws-efs?display_name=tag&sort=semver)](https://github.com/gebalamariusz/terraform-aws-efs/releases)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.7-purple.svg)](https://www.terraform.io/)

Terraform module to create EFS file systems with mount targets and access points.

This module is designed to work seamlessly with [terraform-aws-subnets](https://github.com/gebalamariusz/terraform-aws-subnets) and [terraform-aws-security-group](https://github.com/gebalamariusz/terraform-aws-security-group) modules.

## Features

- EFS file system with encryption
- Mount targets in multiple subnets/AZs
- Access points for ECS/container workloads
- Lifecycle policies for cost optimization
- Automatic backup support
- Configurable performance and throughput modes
- Consistent naming and tagging conventions

## Usage

### Basic usage

\`\`\`hcl
module "efs" {
  source  = "gebalamariusz/efs/aws"
  version = "~> 1.0"

  name        = "jenkins-home"
  environment = "prod"

  subnet_ids         = module.subnets.subnet_ids_by_tier["application"]
  security_group_ids = [module.security_groups.security_group_ids["efs"]]

  tags = var.tags
}
\`\`\`

### With access point for ECS

\`\`\`hcl
module "efs" {
  source  = "gebalamariusz/efs/aws"
  version = "~> 1.0"

  name        = "jenkins-home"
  environment = "prod"

  subnet_ids         = module.subnets.subnet_ids_by_tier["application"]
  security_group_ids = [module.security_groups.security_group_ids["efs"]]

  access_points = {
    "jenkins" = {
      posix_user = {
        uid = 1000
        gid = 1000
      }
      root_directory = {
        path = "/jenkins"
        creation_info = {
          owner_uid   = 1000
          owner_gid   = 1000
          permissions = "755"
        }
      }
    }
  }

  tags = var.tags
}
\`\`\`

### With lifecycle policy

\`\`\`hcl
module "efs" {
  source  = "gebalamariusz/efs/aws"
  version = "~> 1.0"

  name        = "jenkins-home"
  environment = "prod"

  subnet_ids         = module.subnets.subnet_ids_by_tier["application"]
  security_group_ids = [module.security_groups.security_group_ids["efs"]]

  lifecycle_policy = {
    transition_to_ia                    = "AFTER_30_DAYS"
    transition_to_primary_storage_class = "AFTER_1_ACCESS"
  }

  tags = var.tags
}
\`\`\`

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Name for the EFS file system | \`string\` | n/a | yes |
| subnet_ids | List of subnet IDs for mount targets | \`list(string)\` | n/a | yes |
| security_group_ids | List of security group IDs for mount targets | \`list(string)\` | n/a | yes |
| environment | Environment name | \`string\` | \`""\` | no |
| encrypted | Enable encryption | \`bool\` | \`true\` | no |
| kms_key_id | KMS key ID for encryption | \`string\` | \`null\` | no |
| performance_mode | Performance mode (generalPurpose, maxIO) | \`string\` | \`"generalPurpose"\` | no |
| throughput_mode | Throughput mode (bursting, provisioned, elastic) | \`string\` | \`"bursting"\` | no |
| provisioned_throughput_in_mibps | Provisioned throughput (when mode is provisioned) | \`number\` | \`null\` | no |
| lifecycle_policy | Lifecycle policy for IA transition | \`object\` | \`null\` | no |
| access_points | Map of access points to create | \`map(object)\` | \`{}\` | no |
| enable_backup | Enable automatic backups | \`bool\` | \`true\` | no |
| tags | Additional tags | \`map(string)\` | \`{}\` | no |

## Outputs

| Name | Description |
|------|-------------|
| file_system_id | ID of the EFS file system |
| file_system_arn | ARN of the EFS file system |
| file_system_dns_name | DNS name of the EFS file system |
| mount_target_ids | Map of subnet IDs to mount target IDs |
| mount_target_dns_names | Map of subnet IDs to mount target DNS names |
| mount_target_ips | Map of subnet IDs to mount target IPs |
| access_point_ids | Map of access point names to IDs |
| access_point_arns | Map of access point names to ARNs |

## License

MIT
