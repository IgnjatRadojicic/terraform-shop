output "role_arns" {
  description = "ARNs to store in GitHub."
  value       = { for key, role in aws_iam_role.github : key => role.arn }
}
