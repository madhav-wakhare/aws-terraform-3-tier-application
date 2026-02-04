resource "aws_autoscaling_group ""private_asg" {
  launch_configuration = aws_launch_configuration.private_launch_config.id
  for_each = {
    for id in var.private_subnet_ids :  # Iterate over private subnet IDs
    tostring(id) => id                  # Create a map with subnet ID as key and value
  }

  vpc_zone_identifier  = each.value # List of private subnet IDs for ASG
  min_size             = var.asg_min_size
  max_size             = var.asg_max_size
  desired_capacity     = var.asg_desired_capacity

  tag {
    key                 = "Name"
    value               = "wg-${var.environment}-private-asg"
    propagate_at_launch = true
  }

  lifecycle {
    create_before_destroy = true
  }
  
}

# # Attach ASG to ALB Target Group
# resource "aws_autoscaling_attachment" "asg_alb_attachment" {
#   autoscaling_group_name = aws_autoscaling_group.private_asg.name
#   alb_target_group_arn   = var.alb_target_group_arn
# }

# Launch Configuration for Private EC2 Instances in ASG
resource "aws_launch_configuration" "private_launch_config" {
  name_prefix   = "wg-${var.environment}-private-lc-"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  vpc_security_group_ids = [var.private_security_group_id] # Attach the private security group, vpc security group ids takes a list

  key_name = aws_key_pair.private_key.key_name # Associate the key pair created for private host

  lifecycle {
    create_before_destroy = true
  }
}