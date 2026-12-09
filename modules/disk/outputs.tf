output "disk_id" {
  value       = var.clone || var.disk_type == "disk" ? opennebula_image.image.id : data.opennebula_image.image.id
  description = "Echos either the cloned disk id or the original disk ID if it is not cloned."
}
output "size" {
  value       = var.size
  description = "Just echos var.size."
}
