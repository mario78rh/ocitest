# ============================================
# Outputs
# ============================================

output "vm_1_public_ip" {
  description = "IP pública de VM 1"
  value       = oci_core_instance.vm_1.public_ip
}

output "vm_1_private_ip" {
  description = "IP privada de VM 1"
  value       = oci_core_instance.vm_1.private_ip
}

output "vm_2_public_ip" {
  description = "IP pública de VM 2"
  value       = oci_core_instance.vm_2.public_ip
}

output "vm_2_private_ip" {
  description = "IP privada de VM 2"
  value       = oci_core_instance.vm_2.private_ip
}

output "vcn_1_id" {
  description = "OCID de VCN 1"
  value       = oci_core_vcn.vcn_1.id
}

output "vcn_2_id" {
  description = "OCID de VCN 2"
  value       = oci_core_vcn.vcn_2.id
}

output "peering_status" {
  description = "Estado del peering entre VCNs"
  value       = oci_core_local_peering_gateway.lpg_2.peering_status
}

output "ssh_connection_vm_1" {
  description = "Comando SSH para conectar a VM 1"
  value       = "ssh opc@${oci_core_instance.vm_1.public_ip}"
}

output "ssh_connection_vm_2" {
  description = "Comando SSH para conectar a VM 2"
  value       = "ssh opc@${oci_core_instance.vm_2.public_ip}"
}

output "test_peering_command" {
  description = "Comando para probar el peering (ejecutar desde VM 1)"
  value       = "ping ${oci_core_instance.vm_2.private_ip}"
}
