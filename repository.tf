resource "github_repository" "maxiscoding28_go_sandbox" {
  name               = "maxiscoding28_go_sandbox"
  description        = "Go sandbox repo provisioned via Terraform"
  visibility         = "private"
  auto_init          = true
  gitignore_template = "Go"
  license_template   = "mit"
  has_issues         = true

  # to do security configuration 
}

# Issue Labels
resource "github_issue_label" "bug" {
  repository  = github_repository.maxiscoding28_go_sandbox.name
  name        = "bug"
  color       = "d73a4a"
  description = "Something isn't working"
}

resource "github_issue_label" "enhancement" {
  repository  = github_repository.maxiscoding28_go_sandbox.name
  name        = "enhancement"
  color       = "a2eeef"
  description = "New feature or request"
}

resource "github_issue_label" "documentation" {
  repository  = github_repository.maxiscoding28_go_sandbox.name
  name        = "documentation"
  color       = "0075ca"
  description = "Improvements or additions to documentation"
}

resource "github_issue_label" "question" {
  repository  = github_repository.maxiscoding28_go_sandbox.name
  name        = "question"
  color       = "d876e3"
  description = "Further information is requested"
}

resource "github_issue_label" "good_first_issue" {
  repository  = github_repository.maxiscoding28_go_sandbox.name
  name        = "good first issue"
  color       = "7057ff"
  description = "Good for newcomers"
}
