variable "project" {
  description = "Project slug (lower-kebab)"
  type        = string
  default     = "seer"
}

variable "env" {
  description = "Environment (dev|staging|prod)"
  type        = string
  default     = "dev"
}

variable "component" {
  description = "Component or actor name"
  type        = string
  default     = "platform"
}

variable "detail" {
  description = "Optional extra disambiguator"
  type        = string
  default     = null
}

variable "owner" {
  description = "Owner tag value"
  type        = string
  default     = "asad"
}

variable "cost_center" {
  description = "CostCenter tag value"
  type        = string
  default     = "personal"
}

variable "repository" {
  description = "Repository URL tag"
  type        = string
  default     = "https://github.com/yourname/seerahscribe"
}
