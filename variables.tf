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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

