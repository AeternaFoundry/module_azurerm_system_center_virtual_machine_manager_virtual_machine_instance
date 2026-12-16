variable "system_center_virtual_machine_manager_virtual_machine_instances" {
  description = <<EOT
Map of system_center_virtual_machine_manager_virtual_machine_instances, attributes below
Required:
    - custom_location_id
    - scoped_resource_id
    - infrastructure (block):
        - checkpoint_type (optional)
        - system_center_virtual_machine_manager_cloud_id (optional)
        - system_center_virtual_machine_manager_inventory_item_id (optional)
        - system_center_virtual_machine_manager_template_id (optional)
        - system_center_virtual_machine_manager_virtual_machine_server_id (optional)
Optional:
    - system_center_virtual_machine_manager_availability_set_ids
    - hardware (block):
        - cpu_count (optional)
        - dynamic_memory_max_in_mb (optional)
        - dynamic_memory_min_in_mb (optional)
        - limit_cpu_for_migration_enabled (optional)
        - memory_in_mb (optional)
    - network_interface (block):
        - ipv4_address_type (optional)
        - ipv6_address_type (optional)
        - mac_address_type (optional)
        - name (required)
        - virtual_network_id (optional)
    - operating_system (block):
        - admin_password (optional)
        - computer_name (optional)
    - storage_disk (block):
        - bus (optional)
        - bus_type (optional)
        - disk_size_gb (optional)
        - lun (optional)
        - name (optional)
        - storage_qos_policy_name (optional)
        - template_disk_id (optional)
        - vhd_type (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    custom_location_id                                         = string
    scoped_resource_id                                         = string
    system_center_virtual_machine_manager_availability_set_ids = optional(list(string))
    infrastructure = object({
      checkpoint_type                                                 = optional(string)
      system_center_virtual_machine_manager_cloud_id                  = optional(string)
      system_center_virtual_machine_manager_inventory_item_id         = optional(string)
      system_center_virtual_machine_manager_template_id               = optional(string)
      system_center_virtual_machine_manager_virtual_machine_server_id = optional(string)
    })
    hardware = optional(object({
      cpu_count                       = optional(number)
      dynamic_memory_max_in_mb        = optional(number)
      dynamic_memory_min_in_mb        = optional(number)
      limit_cpu_for_migration_enabled = optional(bool)
      memory_in_mb                    = optional(number)
    }))
    network_interface = optional(list(object({
      ipv4_address_type  = optional(string)
      ipv6_address_type  = optional(string)
      mac_address_type   = optional(string)
      name               = string
      virtual_network_id = optional(string)
    })))
    operating_system = optional(object({
      admin_password = optional(string)
      computer_name  = optional(string)
    }))
    storage_disk = optional(list(object({
      bus                     = optional(number)
      bus_type                = optional(string)
      disk_size_gb            = optional(number)
      lun                     = optional(number)
      name                    = optional(string)
      storage_qos_policy_name = optional(string)
      template_disk_id        = optional(string)
      vhd_type                = optional(string)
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
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        can(regex("^(/[^/]+/[^/]+)+$", v.scoped_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.infrastructure.checkpoint_type == null || (contains(["Disabled", "Production", "ProductionOnly", "Standard"], v.infrastructure.checkpoint_type))
      )
    ])
    error_message = "must be one of: \"Disabled\", \"Production\", \"ProductionOnly\", \"Standard\""
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.infrastructure.system_center_virtual_machine_manager_cloud_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.infrastructure.system_center_virtual_machine_manager_cloud_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.infrastructure.system_center_virtual_machine_manager_inventory_item_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.infrastructure.system_center_virtual_machine_manager_inventory_item_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.infrastructure.system_center_virtual_machine_manager_template_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.infrastructure.system_center_virtual_machine_manager_template_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.infrastructure.system_center_virtual_machine_manager_virtual_machine_server_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.infrastructure.system_center_virtual_machine_manager_virtual_machine_server_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.hardware == null || (v.hardware.cpu_count == null || (v.hardware.cpu_count >= 1 && v.hardware.cpu_count <= 64))
      )
    ])
    error_message = "must be between 1 and 64"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.hardware == null || (v.hardware.dynamic_memory_max_in_mb == null || (v.hardware.dynamic_memory_max_in_mb >= 32 && v.hardware.dynamic_memory_max_in_mb <= 1048576))
      )
    ])
    error_message = "must be between 32 and 1048576"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.hardware == null || (v.hardware.dynamic_memory_min_in_mb == null || (v.hardware.dynamic_memory_min_in_mb >= 32 && v.hardware.dynamic_memory_min_in_mb <= 1048576))
      )
    ])
    error_message = "must be between 32 and 1048576"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.hardware == null || (v.hardware.memory_in_mb == null || (v.hardware.memory_in_mb >= 32 && v.hardware.memory_in_mb <= 1048576))
      )
    ])
    error_message = "must be between 32 and 1048576"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.network_interface == null || alltrue([for item in v.network_interface : (can(regex("^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$", item.name)))])
      )
    ])
    error_message = "[from networkValidate.NetworkInterfaceName: must match ^[0-9a-zA-Z][0-9a-zA-Z_.-]{0,62}[0-9a-zA-Z_]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.network_interface == null || alltrue([for item in v.network_interface : (item.virtual_network_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.virtual_network_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.network_interface == null || alltrue([for item in v.network_interface : (item.ipv4_address_type == null || (contains(["Dynamic", "Static"], item.ipv4_address_type)))])
      )
    ])
    error_message = "must be one of: \"Dynamic\", \"Static\""
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.network_interface == null || alltrue([for item in v.network_interface : (item.ipv6_address_type == null || (contains(["Dynamic", "Static"], item.ipv6_address_type)))])
      )
    ])
    error_message = "must be one of: \"Dynamic\", \"Static\""
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.network_interface == null || alltrue([for item in v.network_interface : (item.mac_address_type == null || (contains(["Dynamic", "Static"], item.mac_address_type)))])
      )
    ])
    error_message = "must be one of: \"Dynamic\", \"Static\""
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.operating_system == null || (v.operating_system.computer_name == null || (can(regex("^[a-zA-Z0-9]{1,}$", v.operating_system.computer_name))))
      )
    ])
    error_message = "must only contain alphanumeric characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.operating_system == null || (v.operating_system.admin_password == null || (length(v.operating_system.admin_password) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.bus == null || (item.bus >= 0 && item.bus <= 3))])
      )
    ])
    error_message = "must be between 0 and 3"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.bus_type == null || (contains(["IDE", "SCSI"], item.bus_type)))])
      )
    ])
    error_message = "must be one of: \"IDE\", \"SCSI\""
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.disk_size_gb == null || (item.disk_size_gb >= 1))])
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.lun == null || (item.lun >= 0 && item.lun <= 63))])
      )
    ])
    error_message = "must be between 0 and 63"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.name == null || (can(regex("^[a-zA-Z]([-_a-zA-Z0-9]{0,78}[a-zA-Z0-9])?$", item.name))))])
      )
    ])
    error_message = "must start and end with a letter, may contain alphanumeric characters, dashes or underscores and must be between 1 and 80 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.storage_qos_policy_name == null || (length(item.storage_qos_policy_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.template_disk_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", item.template_disk_id))))])
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.storage_disk == null || alltrue([for item in v.storage_disk : (item.vhd_type == null || (contains(["Dynamic", "Fixed"], item.vhd_type)))])
      )
    ])
    error_message = "must be one of: \"Dynamic\", \"Fixed\""
  }
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_virtual_machine_instances : (
        v.system_center_virtual_machine_manager_availability_set_ids == null || (alltrue([for x in v.system_center_virtual_machine_manager_availability_set_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

