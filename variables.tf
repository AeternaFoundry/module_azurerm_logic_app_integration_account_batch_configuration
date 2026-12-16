variable "logic_app_integration_account_batch_configurations" {
  description = <<EOT
Map of logic_app_integration_account_batch_configurations, attributes below
Required:
    - batch_group_name
    - integration_account_name
    - name
    - resource_group_name
    - release_criteria (block):
        - batch_size (optional)
        - message_count (optional)
        - recurrence (optional, block):
            - end_time (optional)
            - frequency (required)
            - interval (required)
            - schedule (optional, block):
                - hours (optional)
                - minutes (optional)
                - month_days (optional)
                - monthly (optional, block):
                    - week (required)
                    - weekday (required)
                - week_days (optional)
            - start_time (optional)
            - time_zone (optional)
Optional:
    - metadata
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    batch_group_name         = string
    integration_account_name = string
    name                     = string
    resource_group_name      = string
    metadata                 = optional(map(string))
    release_criteria = object({
      batch_size    = optional(number)
      message_count = optional(number)
      recurrence = optional(object({
        end_time  = optional(string)
        frequency = string
        interval  = number
        schedule = optional(object({
          hours      = optional(set(number))
          minutes    = optional(set(number))
          month_days = optional(set(number))
          monthly = optional(list(object({
            week    = number
            weekday = string
          })))
          week_days = optional(set(string))
        }))
        start_time = optional(string)
        time_zone  = optional(string)
      }))
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        (length(v.name) >= 0 && length(v.name) <= 20) && (can(regex("^[A-Za-z0-9]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 0 and 20 characters; contains only letters and numbers"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        can(regex("^[\\w-().]{1,80}$", v.integration_account_name))
      )
    ])
    error_message = "Integration name can contain only letters, numbers, '_','-', '(', ')' or '.'"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        (length(v.batch_group_name) >= 0 && length(v.batch_group_name) <= 80) && (can(regex("^[A-Za-z0-9-_().]+$", v.batch_group_name)))
      )
    ])
    error_message = "all of: must be between 0 and 80 characters; contains only letters, numbers, underlines, dots, parentheses and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.batch_size == null || (v.release_criteria.batch_size >= 1 && v.release_criteria.batch_size <= 83886080)
      )
    ])
    error_message = "must be between 1 and 83886080"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.message_count == null || (v.release_criteria.message_count >= 1 && v.release_criteria.message_count <= 8000)
      )
    ])
    error_message = "must be between 1 and 8000"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (contains(["Day", "Hour", "Minute", "Month", "NotSpecified", "Second", "Week", "Year"], v.release_criteria.recurrence.frequency))
      )
    ])
    error_message = "must be one of: \"Day\", \"Hour\", \"Minute\", \"Month\", \"NotSpecified\", \"Second\", \"Week\", \"Year\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.interval >= 1 && v.release_criteria.recurrence.interval <= 100)
      )
    ])
    error_message = "must be between 1 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.schedule == null || (v.release_criteria.recurrence.schedule.hours == null || (alltrue([for x in v.release_criteria.recurrence.schedule.hours : x >= 0 && x <= 23]))))
      )
    ])
    error_message = "must be between 0 and 23"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.schedule == null || (v.release_criteria.recurrence.schedule.minutes == null || (alltrue([for x in v.release_criteria.recurrence.schedule.minutes : x >= 0 && x <= 59]))))
      )
    ])
    error_message = "must be between 0 and 59"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.schedule == null || (v.release_criteria.recurrence.schedule.month_days == null || (alltrue([for x in v.release_criteria.recurrence.schedule.month_days : (x >= -31 && x <= 31)]))))
      )
    ])
    error_message = "all of: must be between -31 and 31 (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.schedule == null || (v.release_criteria.recurrence.schedule.monthly == null || alltrue([for item in v.release_criteria.recurrence.schedule.monthly : (contains(["Friday", "Monday", "Saturday", "Sunday", "Thursday", "Tuesday", "Wednesday"], item.weekday))])))
      )
    ])
    error_message = "must be one of: \"Friday\", \"Monday\", \"Saturday\", \"Sunday\", \"Thursday\", \"Tuesday\", \"Wednesday\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.schedule == null || (v.release_criteria.recurrence.schedule.monthly == null || alltrue([for item in v.release_criteria.recurrence.schedule.monthly : ((item.week >= -5 && item.week <= 5))])))
      )
    ])
    error_message = "all of: must be between -5 and 5 (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.release_criteria.recurrence == null || (v.release_criteria.recurrence.schedule == null || (v.release_criteria.recurrence.schedule.week_days == null || (alltrue([for x in v.release_criteria.recurrence.schedule.week_days : contains(["Friday", "Monday", "Saturday", "Sunday", "Thursday", "Tuesday", "Wednesday"], x)]))))
      )
    ])
    error_message = "must be one of: \"Friday\", \"Monday\", \"Saturday\", \"Sunday\", \"Thursday\", \"Tuesday\", \"Wednesday\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_batch_configurations : (
        v.metadata == null || (alltrue([for x in v.metadata : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

