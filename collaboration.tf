# Pull Requests
resource "github_repository_pull_request" "main_to_dev" {
  base_repository = github_repository.maxiscoding28_go_sandbox.name
  base_ref        = github_branch.dev.branch
  head_ref        = "main"
  title           = "Sync main to dev"
  body            = "Pull request to sync changes from main to dev"
}

resource "github_repository_pull_request" "dev_to_staging" {
  base_repository = github_repository.maxiscoding28_go_sandbox.name
  base_ref        = github_branch.staging.branch
  head_ref        = github_branch.dev.branch
  title           = "Sync dev to staging"
  body            = "Pull request to sync changes from dev to staging"
}

resource "github_repository_pull_request" "staging_to_prod" {
  base_repository = github_repository.maxiscoding28_go_sandbox.name
  base_ref        = github_branch.prod.branch
  head_ref        = github_branch.staging.branch
  title           = "Sync staging to prod"
  body            = "Pull request to sync changes from staging to prod"
}

resource "github_repository_pull_request" "prod_to_main" {
  base_repository = github_repository.maxiscoding28_go_sandbox.name
  base_ref        = "main"
  head_ref        = github_branch.prod.branch
  title           = "Sync prod to main"
  body            = "Pull request to sync changes from prod to main"
}

resource "github_repository_pull_request" "feature_1_to_main" {
  base_repository = github_repository.maxiscoding28_go_sandbox.name
  base_ref        = "main"
  head_ref        = github_branch.feature_1.branch
  title           = "Merge feature-1 to main"
  body            = "Pull request to merge feature-1 changes into main"
}

resource "github_repository_pull_request" "feature_2_to_main" {
  base_repository = github_repository.maxiscoding28_go_sandbox.name
  base_ref        = "main"
  head_ref        = github_branch.feature_2.branch
  title           = "Merge feature-2 to main"
  body            = "Pull request to merge feature-2 changes into main"
}

# Issues
resource "github_issue" "bug_issue" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  title      = "Application crashes on startup"
  body       = <<-EOT
    ## Description
    The application crashes when attempting to start with certain configurations.

    ## Steps to Reproduce
    1. Run `go run main.go`
    2. Observe the crash

    ## Expected Behavior
    Application should start successfully

    ## Actual Behavior
    Application crashes with error message
  EOT
  labels     = [github_issue_label.bug.name]
}

resource "github_issue" "enhancement_issue" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  title      = "Add logging functionality"
  body       = <<-EOT
    ## Feature Request
    Add structured logging to the application to help with debugging and monitoring.

    ## Proposed Solution
    Integrate a logging library like `logrus` or `zap` for structured logging.

    ## Benefits
    - Better debugging capabilities
    - Easier monitoring in production
    - Standardized log format
  EOT
  labels     = [github_issue_label.enhancement.name]
}

resource "github_issue" "documentation_issue" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  title      = "Update README with setup instructions"
  body       = <<-EOT
    ## Documentation Update Needed
    The README is missing clear setup and installation instructions.

    ## What Should Be Added
    - Prerequisites
    - Installation steps
    - Configuration guide
    - Usage examples

    ## Priority
    Medium - helps new contributors get started
  EOT
  labels     = [github_issue_label.documentation.name, github_issue_label.good_first_issue.name]
}

resource "github_issue" "question_issue" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  title      = "Best practices for branch management?"
  body       = <<-EOT
    ## Question
    What are the recommended best practices for managing the dev, staging, and prod branches?

    ## Context
    We have multiple environment branches and want to ensure we follow proper workflows.

    ## Additional Information
    - Currently using feature branches
    - Need clarity on merge strategies
  EOT
  labels     = [github_issue_label.question.name]
}
