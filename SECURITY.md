# Security Policy

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| 1.x     | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability in this module, please report it responsibly:

1. **Do not** open a public GitHub issue for security vulnerabilities
2. Email the maintainer directly at: security@haitmg.pl
3. Include detailed information about the vulnerability
4. Allow reasonable time for a fix before public disclosure

## Security Best Practices

When using this module:

- Always enable encryption (`encrypted = true` - default)
- Use a customer-managed KMS key for sensitive data
- Configure appropriate security groups to restrict NFS access
- Use access points with POSIX user permissions for container workloads
- Enable automatic backups for data protection
- Follow the principle of least privilege for EFS access
- Use VPC endpoints for EFS in private subnets
