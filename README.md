# AWS Multi-Stage CI/CD Pipeline

This project demonstrates a complete enterprise-grade CI/CD pipeline using AWS native services. It automatically builds, tests, and deploys your applications with zero downtime.

## Architecture Overview

```
Developer Push → CodeCommit → CodeBuild → CodePipeline → CodeDeploy → EC2 Instances → Application Load Balancer
```

### AWS Services Used

- **AWS CodeCommit**: Source code repository (Git-based)
- **AWS CodeBuild**: Build and test automation
- **AWS CodePipeline**: CI/CD orchestration
- **AWS CodeDeploy**: Zero-downtime deployment
- **Amazon EC2**: Application hosting
- **Application Load Balancer**: Traffic distribution and high availability
- **Amazon S3**: Build artifacts storage
- **IAM**: Security roles and permissions
- **CloudWatch**: Logging and monitoring

## Features

- ✅ **Automated CI/CD**: Push code → automatic deployment
- ✅ **Multi-stage pipeline**: Source → Build → Test → Deploy
- ✅ **Zero downtime deployments** with CodeDeploy
- ✅ **Load balancer integration** for high availability
- ✅ **Infrastructure as Code** with Terraform
- ✅ **Secure**: Least privilege IAM roles
- ✅ **Scalable**: Multiple EC2 instances behind load balancer
- ✅ **Monitoring**: CloudWatch logs for all stages

## Prerequisites

1. **AWS CLI configured** with appropriate credentials
2. **Terraform installed** (>= 1.0)
3. **Git installed**
4. An **EC2 Key Pair** (optional, for SSH access)

## Quick Start

### 1. Deploy Infrastructure

```bash
# Clone this repository
git clone <your-repo-url>
cd aws-cicd-pipeline

# Navigate to terraform directory
cd terraform

# Initialize Terraform
terraform init

# Review the planned changes
terraform plan

# Deploy the infrastructure
terraform apply
```

### 2. Get Repository URLs

After deployment, Terraform will output the CodeCommit repository URLs:

```bash
# Get the repository clone URLs
terraform output codecommit_repository_clone_url_http
terraform output codecommit_repository_clone_url_ssh
```

### 3. Push Sample Application

```bash
# Clone the CodeCommit repository
git clone <codecommit-clone-url> my-app
cd my-app

# Copy the sample application
cp -r ../sample-app/* .

# Add and commit files
git add .
git commit -m "Initial commit - sample web application"
git push origin main
```

### 4. Watch the Pipeline

Once you push to the `main` branch:

1. **CodePipeline** will automatically trigger
2. **CodeBuild** will run the build process
3. **CodeDeploy** will deploy to EC2 instances
4. Your app will be available via the **Load Balancer**

## Configuration

### Variables

You can customize the deployment by modifying `terraform/terraform.tfvars`:

```hcl
# Basic Configuration
aws_region = "us-east-1"
environment = "dev"
project_name = "my-cicd-demo"

# Application Configuration
repository_name = "my-web-app"
application_name = "my-web-app"

# Infrastructure
instance_type = "t3.micro"
key_pair_name = "my-key-pair"  # Optional

# Security
allowed_cidrs = ["0.0.0.0/0"]  # Restrict this in production

# Notifications
notification_email = "admin@example.com"  # Optional
```

## File Structure

```
aws-cicd-pipeline/
├── terraform/              # Infrastructure as Code
│   ├── main.tf             # Main configuration
│   ├── variables.tf        # Input variables
│   ├── outputs.tf          # Output values
│   ├── iam.tf              # IAM roles and policies
│   ├── codecommit.tf       # Source repository
│   ├── codebuild.tf        # Build configuration
│   ├── codepipeline.tf     # Pipeline orchestration
│   ├── codedeploy.tf       # Deployment configuration
│   ├── ec2.tf              # EC2 instances and networking
│   └── s3.tf               # Artifact storage
├── sample-app/              # Sample web application
│   ├── index.html          # Web application
│   ├── buildspec.yml       # CodeBuild instructions
│   ├── appspec.yml         # CodeDeploy instructions
│   └── scripts/            # Deployment hooks
│       ├── install_dependencies.sh
│       ├── start_server.sh
│       ├── stop_server.sh
│       └── validate_service.sh
├── scripts/
│   └── user_data.sh        # EC2 initialization script
└── README.md
```

## Pipeline Stages

### 1. Source Stage (CodeCommit)
- Monitors the `main` branch for changes
- Automatically triggers pipeline on commits
- Provides source code to build stage

### 2. Build Stage (CodeBuild)
- Installs dependencies
- Runs automated tests
- Creates deployment artifacts
- Stores artifacts in S3

### 3. Deploy Stage (CodeDeploy)
- Downloads artifacts from S3
- Deploys to EC2 instances
- Runs deployment hooks
- Validates deployment success

## Deployment Hooks

The CodeDeploy process uses these lifecycle hooks:

1. **BeforeInstall**: Install dependencies
2. **ApplicationStop**: Stop running services
3. **Install**: Deploy application files
4. **ApplicationStart**: Start services
5. **ValidateService**: Health check

## Customization

### Adding Tests

Edit `sample-app/buildspec.yml` to add your test commands:

```yaml
pre_build:
  commands:
    - echo "Installing test dependencies..."
    - npm install
    - echo "Running unit tests..."
    - npm test
    - echo "Running integration tests..."
    - npm run test:integration
```

### Different Application Types

This pipeline works with any application that can run on EC2:

- **Static websites** (HTML/CSS/JS)
- **Node.js applications**
- **Python applications**
- **Java applications**
- **Docker containers**

Modify the `buildspec.yml` and deployment scripts accordingly.

### Blue/Green Deployments

Uncomment the blue/green configuration in `terraform/codedeploy.tf` for zero-downtime deployments with automatic rollback.

## Monitoring and Troubleshooting

### Pipeline Status
- View pipeline status in AWS Console → CodePipeline
- Check individual stage logs in CodeBuild and CodeDeploy

### Application Logs
- EC2 instances: `/var/log/httpd/`
- CodeDeploy agent: `/var/log/aws/codedeploy-agent/`
- CodeBuild logs: CloudWatch Logs

### Common Issues

1. **Build Fails**: Check CodeBuild logs in CloudWatch
2. **Deployment Fails**: Check CodeDeploy deployment logs
3. **Application Not Accessible**: Verify security groups and load balancer health checks

## Security Best Practices

✅ **Least Privilege IAM**: Each service has minimal required permissions
✅ **Encrypted Storage**: S3 artifacts encrypted at rest
✅ **VPC Isolation**: Resources deployed in dedicated VPC
✅ **Security Groups**: Restrict network access
✅ **No Hardcoded Secrets**: Use AWS Systems Manager Parameter Store for secrets

## Cost Optimization

- **CodeCommit**: Free for first 5 users
- **CodeBuild**: Pay per build minute
- **CodePipeline**: $1/month per pipeline
- **CodeDeploy**: Free for EC2 deployments
- **EC2**: Use t3.micro (eligible for free tier)
- **S3**: Pay for storage (minimal for artifacts)

## Cleanup

To avoid ongoing charges, destroy the infrastructure:

```bash
cd terraform
terraform destroy
```

## Next Steps

1. **Add More Environments**: Create separate pipelines for staging/production
2. **Implement Testing**: Add unit tests, integration tests, security scans
3. **Add Notifications**: Configure SNS for deployment status
4. **Container Deployment**: Modify for ECS/EKS deployment
5. **Database Integration**: Add RDS and migration scripts
6. **Monitoring**: Add CloudWatch dashboards and alarms

## Support

This is a demonstration project showcasing AWS CI/CD capabilities. For production use:

- Review and adjust security settings
- Implement proper secret management
- Add comprehensive monitoring
- Set up proper backup strategies
- Configure disaster recovery