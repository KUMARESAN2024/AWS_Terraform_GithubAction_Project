
output "vpc_id" {
  description = "Created VPC ID"
  value       = module.networking.vpc_id
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "EC2 Elastic IP"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "Web application URL"
  value       = module.compute.application_url
}

output "s3_bucket_name" {
  description = "Application S3 bucket"
  value       = aws_s3_bucket.application.id
}

output "iam_role_name" {
  description = "EC2 IAM Role"
  value       = module.compute.iam_role_name
}

output "public_subnet_1_id" {
  value = module.networking.public_subnet_1_id
}

output "public_subnet_2_id" {
  value = module.networking.public_subnet_2_id
}