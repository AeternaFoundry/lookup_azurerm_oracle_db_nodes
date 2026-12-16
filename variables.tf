variable "oracle_db_nodes_lookup" {
  description = <<EOT
Map of oracle_db_nodes_lookup, attributes below
Required:
    - cloud_vm_cluster_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    cloud_vm_cluster_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_db_nodes_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cloud_vm_cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

