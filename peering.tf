# ============================================
# Local Peering Gateways
# ============================================

# LPG en VCN 1
resource "oci_core_local_peering_gateway" "lpg_1" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_1.id
  display_name   = "lpg-vcn-1-to-vcn-2"
}

# LPG en VCN 2
resource "oci_core_local_peering_gateway" "lpg_2" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_2.id
  display_name   = "lpg-vcn-2-to-vcn-1"

  # Conectar al LPG de VCN 1
  peer_id = oci_core_local_peering_gateway.lpg_1.id
}
