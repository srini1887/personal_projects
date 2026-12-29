output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Subnet IDs keyed by availability zone."
  value       = { for zone, subnet in aws_subnet.public : zone => subnet.id }
}

output "security_group_id" {
  description = "Security group attached to both EC2 instances."
  value       = aws_security_group.public_servers.id
}

output "windows_public_ip" {
  description = "Public IPv4 address of the Windows Server 2022 instance."
  value       = aws_instance.windows.public_ip
}

output "windows_rdp_command" {
  description = "Command to connect to Windows using Remote Desktop."
  value       = "mstsc /v:${aws_instance.windows.public_ip}:${var.rdp_port}"
}

output "amazon_linux_public_ip" {
  description = "Public IPv4 address of the Amazon Linux instance."
  value       = aws_instance.amazon_linux.public_ip
}

output "amazon_linux_ssh_command" {
  description = "SSH command for Amazon Linux (an SSH security-group rule is not enabled by default)."
  value       = "ssh -i <private-key-file> ec2-user@${aws_instance.amazon_linux.public_ip}"
}
