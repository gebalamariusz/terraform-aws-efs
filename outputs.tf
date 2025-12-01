# ------------------------------------------------------------------------------
# EFS FILE SYSTEM OUTPUTS
# ------------------------------------------------------------------------------

output "file_system_id" {
  description = "ID of the EFS file system"
  value       = aws_efs_file_system.this.id
}

output "file_system_arn" {
  description = "ARN of the EFS file system"
  value       = aws_efs_file_system.this.arn
}

output "file_system_dns_name" {
  description = "DNS name of the EFS file system"
  value       = aws_efs_file_system.this.dns_name
}

# ------------------------------------------------------------------------------
# MOUNT TARGET OUTPUTS
# ------------------------------------------------------------------------------

output "mount_target_ids" {
  description = "Map of subnet IDs to mount target IDs"
  value = {
    for subnet_id, mt in aws_efs_mount_target.this : subnet_id => mt.id
  }
}

output "mount_target_dns_names" {
  description = "Map of subnet IDs to mount target DNS names"
  value = {
    for subnet_id, mt in aws_efs_mount_target.this : subnet_id => mt.dns_name
  }
}

output "mount_target_ips" {
  description = "Map of subnet IDs to mount target IP addresses"
  value = {
    for subnet_id, mt in aws_efs_mount_target.this : subnet_id => mt.ip_address
  }
}

# ------------------------------------------------------------------------------
# ACCESS POINT OUTPUTS
# ------------------------------------------------------------------------------

output "access_point_ids" {
  description = "Map of access point names to their IDs"
  value = {
    for name, ap in aws_efs_access_point.this : name => ap.id
  }
}

output "access_point_arns" {
  description = "Map of access point names to their ARNs"
  value = {
    for name, ap in aws_efs_access_point.this : name => ap.arn
  }
}

# ------------------------------------------------------------------------------
# CONVENIENCE OUTPUTS
# ------------------------------------------------------------------------------

output "efs" {
  description = "All EFS attributes"
  value = {
    id       = aws_efs_file_system.this.id
    arn      = aws_efs_file_system.this.arn
    dns_name = aws_efs_file_system.this.dns_name
  }
}
