variable "mssql_managed_instance_start_stop_schedules" {
  description = <<EOT
Map of mssql_managed_instance_start_stop_schedules, attributes below
Required:
    - managed_instance_id
    - schedule (block):
        - start_day (required)
        - start_time (required)
        - stop_day (required)
        - stop_time (required)
Optional:
    - description
    - timezone_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    managed_instance_id = string
    description         = optional(string)
    timezone_id         = optional(string)
    schedule = list(object({
      start_day  = string
      start_time = string
      stop_day   = string
      stop_time  = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        length(v.schedule) >= 1
      )
    ])
    error_message = "Each schedule list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_instance_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        alltrue([for item in v.schedule : (contains(["Friday", "Monday", "Saturday", "Sunday", "Thursday", "Tuesday", "Wednesday"], item.start_day))])
      )
    ])
    error_message = "must be one of: \"Friday\", \"Monday\", \"Saturday\", \"Sunday\", \"Thursday\", \"Tuesday\", \"Wednesday\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        alltrue([for item in v.schedule : (length(item.start_time) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        alltrue([for item in v.schedule : (contains(["Friday", "Monday", "Saturday", "Sunday", "Thursday", "Tuesday", "Wednesday"], item.stop_day))])
      )
    ])
    error_message = "must be one of: \"Friday\", \"Monday\", \"Saturday\", \"Sunday\", \"Thursday\", \"Tuesday\", \"Wednesday\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        alltrue([for item in v.schedule : (length(item.stop_time) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_instance_start_stop_schedules : (
        v.timezone_id == null || (length(v.timezone_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

