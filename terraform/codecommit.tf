# CodeCommit Repository
# This is where your source code will be stored and versioned

resource "aws_codecommit_repository" "main" {
  repository_name   = var.repository_name
  repository_description = "Repository for ${var.project_name} application"

  tags = {
    Name = "${var.project_name}-repository"
  }
}

# Create a default branch trigger for the pipeline
resource "aws_codecommit_trigger" "main" {
  depends_on      = [aws_codecommit_repository.main]
  repository_name = aws_codecommit_repository.main.repository_name

  trigger {
    name            = "pipeline-trigger"
    events          = ["all"]
    destination_arn = aws_codepipeline.main.arn
  }
}