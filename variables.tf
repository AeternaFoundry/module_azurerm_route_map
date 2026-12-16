variable "route_maps" {
  description = <<EOT
Map of route_maps, attributes below
Required:
    - name
    - virtual_hub_id
Optional:
    - rule (block):
        - action (optional, block):
            - parameter (optional, block):
                - as_path (optional)
                - community (optional)
                - route_prefix (optional)
            - type (required)
        - match_criterion (optional, block):
            - as_path (optional)
            - community (optional)
            - match_condition (required)
            - route_prefix (optional)
        - name (required)
        - next_step_if_matched (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name           = string
    virtual_hub_id = string
    rule = optional(list(object({
      action = optional(list(object({
        parameter = optional(list(object({
          as_path      = optional(list(string))
          community    = optional(list(string))
          route_prefix = optional(list(string))
        })))
        type = string
      })))
      match_criterion = optional(list(object({
        as_path         = optional(list(string))
        community       = optional(list(string))
        match_condition = string
        route_prefix    = optional(list(string))
      })))
      name                 = string
      next_step_if_matched = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        (can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]+[a-zA-Z_0-9]$", v.name))) && (length(v.name) >= 1 && length(v.name) <= 80)
      )
    ])
    error_message = "all of: the name must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods or hyphens; must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_hub_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.action == null || alltrue([for item in item.action : (item.parameter == null || alltrue([for item in item.parameter : (item.as_path == null || (alltrue([for x in item.as_path : length(x) > 0])))]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.action == null || alltrue([for item in item.action : (item.parameter == null || alltrue([for item in item.parameter : (item.community == null || (alltrue([for x in item.community : length(x) > 0])))]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.action == null || alltrue([for item in item.action : (item.parameter == null || alltrue([for item in item.parameter : (item.route_prefix == null || (alltrue([for x in item.route_prefix : length(x) > 0])))]))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.action == null || alltrue([for item in item.action : (contains(["Add", "Drop", "Remove", "Replace", "Unknown"], item.type))]))])
      )
    ])
    error_message = "must be one of: \"Add\", \"Drop\", \"Remove\", \"Replace\", \"Unknown\""
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.match_criterion == null || alltrue([for item in item.match_criterion : (contains(["Contains", "Equals", "NotContains", "NotEquals", "Unknown"], item.match_condition))]))])
      )
    ])
    error_message = "must be one of: \"Contains\", \"Equals\", \"NotContains\", \"NotEquals\", \"Unknown\""
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.match_criterion == null || alltrue([for item in item.match_criterion : (item.as_path == null || (alltrue([for x in item.as_path : length(x) > 0])))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.match_criterion == null || alltrue([for item in item.match_criterion : (item.community == null || (alltrue([for x in item.community : length(x) > 0])))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.match_criterion == null || alltrue([for item in item.match_criterion : (item.route_prefix == null || (alltrue([for x in item.route_prefix : length(x) > 0])))]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.route_maps : (
        v.rule == null || alltrue([for item in v.rule : (item.next_step_if_matched == null || (contains(["Continue", "Terminate", "Unknown"], item.next_step_if_matched)))])
      )
    ])
    error_message = "must be one of: \"Continue\", \"Terminate\", \"Unknown\""
  }
}

