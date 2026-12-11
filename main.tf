resource "github_repository" "lab" {
  name        = "devops-terraform-lab"
  description = "Managed by Terraform"
  visibility  = "public"
  auto_init   = true
  has_issues  = true
}

output "repository_url" {
  value = github_repository.lab.html_url
}

resource "github_repository_ruleset" "main" {
  name        = "protect-main-pr13"
  repository  = github_repository.lab.name
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/heads/main"]
      exclude = []
    }
  }

  rules {
    pull_request {
      required_approving_review_count = 1
      dismiss_stale_reviews_on_push   = true
    }
  }
}

resource "github_repository_collaborator" "reviewer" {
  count      = var.collaborator_login == "" ? 0 : 1
  repository = github_repository.lab.name
  username   = var.collaborator_login
  permission = "push"
}

resource "github_repository_webhook" "events" {
  repository = github_repository.lab.name
  active     = var.webhook_active
  events     = var.webhook_events

  configuration {
    url          = var.webhook_url
    content_type = "json"
    insecure_ssl = false
  }
}
