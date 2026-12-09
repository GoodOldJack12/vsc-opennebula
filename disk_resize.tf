check "disk_resize" {
  assert {
    condition     = opennebula_virtual_machine.main.disk[0].computed_size == var.rootdisk_size * 1024
    error_message = "Disk 0 is ${opennebula_virtual_machine.main.disk[0].computed_size} MiB, expected ${var.rootdisk_size * 1024}. Run `tofu apply` again to resize the disk"
  }
}
