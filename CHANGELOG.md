# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-11-28

### Added

- Initial release of AWS EFS Terraform module
- EFS file system with encryption at rest
- Mount targets in multiple subnets/AZs
- Access points for ECS/container workloads
- POSIX user configuration for access points
- Lifecycle policies for cost optimization (IA transition)
- Automatic backup support
- Configurable performance and throughput modes
- Consistent naming with name prefix and environment
- Consistent tagging with `ManagedBy` and `Module` tags
- CI pipeline with terraform fmt, validate, tflint, and tfsec
- MIT License

[1.0.0]: https://github.com/gebalamariusz/terraform-aws-efs/releases/tag/v1.0.0
