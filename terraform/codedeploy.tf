# CodeDeploy Application and Deployment Configuration
# This handles the deployment of your application to EC2 instances

resource "aws_codedeploy_app" "main" {
  compute_platform = "Server"
  name             = var.application_name

  tags = {
    Name = "${var.project_name}-codedeploy-app"
  }
}

resource "aws_codedeploy_deployment_group" "main" {
  app_name              = aws_codedeploy_app.main.name
  deployment_group_name = "${var.application_name}-deployment-group"
  service_role_arn      = aws_iam_role.codedeploy.arn

  # Deployment configuration - you can change this to other strategies
  deployment_config_name = "CodeDeployDefault.AllAtOnceAutoScaling"

  # Target EC2 instances by tag
  ec2_tag_filter {
    key   = "Type"
    type  = "KEY_AND_VALUE"
    value = "WebServer"
  }

  # Auto rollback configuration
  auto_rollback_configuration {
    enabled = true
    events  = ["DEPLOYMENT_FAILURE"]
  }

  # Blue/Green deployment configuration (optional - uncomment to use)
  # blue_green_deployment_config {
  #   terminate_blue_instances_on_deployment_success {
  #     action                         = "TERMINATE"
  #     termination_wait_time_in_minutes = 5
  #   }
  #
  #   deployment_ready_option {
  #     action_on_timeout = "CONTINUE_DEPLOYMENT"
  #   }
  #
  #   green_fleet_provisioning_option {
  #     action = "COPY_AUTO_SCALING_GROUP"
  #   }
  # }

  # Load balancer configuration
  load_balancer_info {
    target_group_info {
      name = aws_lb_target_group.main.name
    }
  }

  tags = {
    Name = "${var.project_name}-deployment-group"
  }
}

# SNS topic for deployment notifications (optional)
resource "aws_sns_topic" "deployment_notifications" {
  name = "${var.project_name}-deployment-notifications"

  tags = {
    Name = "${var.project_name}-deployment-notifications"
  }
}

resource "aws_sns_topic_subscription" "deployment_notifications" {
  count = var.notification_email != "" ? 1 : 0

  topic_arn = aws_sns_topic.deployment_notifications.arn
  protocol  = "email"
  endpoint  = var.notification_email
}