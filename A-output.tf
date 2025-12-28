# # Outputs display important information after terraform apply
# output "vpc_id" {
#   description = "ID of the VPC"
#   value       = aws_vpc.sunday-funday-vpc.id
# }

# output "web_access_instructions" {
#   description = "Instructions to access the web server on the EC2 instance"
#   value       = "You can access the web server at http://${aws_lb.app1_alb.dns_name}"
# }