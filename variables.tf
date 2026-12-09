variable "container_app_environment_managed_certificates" {
  description = <<EOT
Map of container_app_environment_managed_certificates, attributes below
Required:
    - container_app_environment_id
    - name
    - subject_name
Optional:
    - domain_control_validation
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    container_app_environment_id = string
    name                         = string
    subject_name                 = string
    domain_control_validation    = optional(string)
    tags                         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_app_environment_managed_certificates : (
        length(v.subject_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_environment_managed_certificates : (
        v.domain_control_validation == null || (contains(["CNAME", "HTTP"], v.domain_control_validation))
      )
    ])
    error_message = "must be one of: CNAME, HTTP"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_environment_managed_certificates : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

