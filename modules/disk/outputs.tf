output "disk_id" {
  value = var.clone || var.disk_type == "disk" ? opennebula_image.image.id : data.opennebula_image.image.id
}
