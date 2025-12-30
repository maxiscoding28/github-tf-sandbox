# Create branches
resource "github_branch" "dev" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  branch     = "dev"
}

resource "github_branch" "staging" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  branch     = "staging"
}

resource "github_branch" "prod" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  branch     = "prod"
}

resource "github_branch" "feature_1" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  branch     = "feature-1"
}

resource "github_branch" "feature_2" {
  repository = github_repository.maxiscoding28_go_sandbox.name
  branch     = "feature-2"
}

# Create main.go files on each branch
resource "github_repository_file" "main_go_main" {
  repository          = github_repository.maxiscoding28_go_sandbox.name
  branch              = "main"
  file                = "main.go"
  content             = <<-EOT
    package main

    import "fmt"

    func main() {
        fmt.Println("Hello from main branch!")
    }
  EOT
  commit_message      = "Add main.go to main branch"
  overwrite_on_create = true
}

resource "github_repository_file" "main_go_dev" {
  repository          = github_repository.maxiscoding28_go_sandbox.name
  branch              = github_branch.dev.branch
  file                = "main.go"
  content             = <<-EOT
    package main

    import "fmt"

    func main() {
        fmt.Println("Hello from dev branch!")
    }
  EOT
  commit_message      = "Add main.go to dev branch"
  overwrite_on_create = true
}

resource "github_repository_file" "main_go_staging" {
  repository          = github_repository.maxiscoding28_go_sandbox.name
  branch              = github_branch.staging.branch
  file                = "main.go"
  content             = <<-EOT
    package main

    import "fmt"

    func main() {
        fmt.Println("Hello from staging branch!")
    }
  EOT
  commit_message      = "Add main.go to staging branch"
  overwrite_on_create = true
}

resource "github_repository_file" "main_go_prod" {
  repository          = github_repository.maxiscoding28_go_sandbox.name
  branch              = github_branch.prod.branch
  file                = "main.go"
  content             = <<-EOT
    package main

    import "fmt"

    func main() {
        fmt.Println("Hello from prod branch!")
    }
  EOT
  commit_message      = "Add main.go to prod branch"
  overwrite_on_create = true
}

resource "github_repository_file" "main_go_feature_1" {
  repository          = github_repository.maxiscoding28_go_sandbox.name
  branch              = github_branch.feature_1.branch
  file                = "main.go"
  content             = <<-EOT
    package main

    import "fmt"

    func main() {
        fmt.Println("Hello from feature-1 branch!")
    }
  EOT
  commit_message      = "Add main.go to feature-1 branch"
  overwrite_on_create = true
}

resource "github_repository_file" "main_go_feature_2" {
  repository          = github_repository.maxiscoding28_go_sandbox.name
  branch              = github_branch.feature_2.branch
  file                = "main.go"
  content             = <<-EOT
    package main

    import "fmt"

    func main() {
        fmt.Println("Hello from feature-2 branch!")
    }
  EOT
  commit_message      = "Add main.go to feature-2 branch"
  overwrite_on_create = true
}

# Branch Protection
resource "github_branch_protection" "main" {
  repository_id = github_repository.maxiscoding28_go_sandbox.node_id
  pattern       = "main"

  required_pull_request_reviews {
    dismiss_stale_reviews           = true
    require_code_owner_reviews      = false
    required_approving_review_count = 1
  }

  required_status_checks {
    strict = true
  }

  enforce_admins = false

  require_signed_commits = false

  allows_deletions    = false
  allows_force_pushes = false
}
