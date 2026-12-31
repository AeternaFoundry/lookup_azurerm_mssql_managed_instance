variable "mssql_managed_instance_lookup" {
  description = <<EOT
Map of mssql_managed_instance_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_lookup : (
        can(regex("^[0-9a-z]([-0-9a-z]{0,61}[0-9a-z])?$", v.name))
      )
    ])
    error_message = "can contain only lowercase letters, numbers, and '-', but can't start or end with '-' or have more than 63 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

