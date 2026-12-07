check "disk_resize" {
  assert {
    condition     = opennebula_virtual_machine.main.disk[0].computed_size == local.rootdisk_size
    error_message = "Disk 0 is ${opennebula_virtual_machine.main.disk[0].computed_size} MiB, expected ${coalesce(local.rootdisk_size,"null")}. Run `tofu apply` again to resize the disk"
  }
}
check "disk_count" {
  assert {
    condition     = (length(opennebula_virtual_machine.main.disk) - 1) == length(var.disks)
    error_message = "Some disks in var.disks are not mounted. Mount them to the VM manually!"
  }
}
