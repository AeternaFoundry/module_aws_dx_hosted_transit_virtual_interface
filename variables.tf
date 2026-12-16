variable "dx_hosted_transit_virtual_interfaces" {
  description = <<EOT
Map of dx_hosted_transit_virtual_interfaces, attributes below
Required:
    - address_family
    - connection_id
    - name
    - owner_account_id
    - vlan
Optional:
    - amazon_address
    - bgp_asn
    - bgp_asn_long
    - bgp_auth_key
    - customer_address
    - mtu
    - rate_limit
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    address_family   = string
    connection_id    = string
    name             = string
    owner_account_id = string
    vlan             = number
    amazon_address   = optional(string)
    bgp_asn          = optional(number)
    bgp_asn_long     = optional(string)
    bgp_auth_key     = optional(string)
    customer_address = optional(string)
    mtu              = optional(number)
    rate_limit       = optional(string)
    region           = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dx_hosted_transit_virtual_interfaces : (
        v.mtu == null || (contains([1500, 8500], v.mtu))
      )
    ])
    error_message = "must be one of: 1500, 8500"
  }
  validation {
    condition = alltrue([
      for k, v in var.dx_hosted_transit_virtual_interfaces : (
        v.vlan >= 1 && v.vlan <= 4094
      )
    ])
    error_message = "must be between 1 and 4094"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

