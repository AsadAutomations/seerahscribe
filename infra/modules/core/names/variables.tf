variable "project" {
  description = "Project slug (lower-kebab)"
  type        = string
}

variable "env" {
  description = "Environment (dev|staging|prod)"
  type        = string
}

variable "component" {
  description = "Component or actor name"
  type        = string
}

variable "detail" {
  description = "Optional extra disambiguator"
  type        = string
  default     = null
}

variable "extra_tags" {
  description = "Additional tags to merge onto the mandatory set"
  type        = map(string)
  default     = {}
}

variable "repository" {
  description = "Optional repository URL for tagging"
  type        = string
  default     = null
}
