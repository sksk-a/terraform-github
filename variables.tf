variable "github_owner" {
  type = string
}

variable "collaborator_login" {
  type    = string
  default = ""
}

variable "webhook_url" {
  type      = string
  sensitive = true
  default   = ""
}

variable "webhook_active" {
  type    = bool
  default = true
}

variable "webhook_events" {
  type    = list(string)
  default = ["issues"]
}
