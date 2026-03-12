# ============================================
# Availability Domain Data Source
# ============================================
data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

# ============================================
# VCN 1
# ============================================
resource "oci_core_vcn" "vcn_1" {
  compartment_id = var.compartment_ocid
  cidr_blocks    = [var.vcn_1_cidr]
  display_name   = "vcn-1"
  dns_label      = "vcn1"
}

resource "oci_core_internet_gateway" "igw_1" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_1.id
  display_name   = "igw-vcn-1"
  enabled        = true
}

resource "oci_core_route_table" "rt_1" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_1.id
  display_name   = "rt-vcn-1"

  route_rules {
    network_entity_id = oci_core_internet_gateway.igw_1.id
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
  }

  # Ruta al peering con VCN 2
  route_rules {
    network_entity_id = oci_core_local_peering_gateway.lpg_1.id
    destination       = var.vcn_2_cidr
    destination_type  = "CIDR_BLOCK"
  }
}

resource "oci_core_security_list" "sl_1" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_1.id
  display_name   = "sl-vcn-1"

  # Permitir todo el tráfico de salida
  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
    stateless   = false
  }

  # SSH desde cualquier lugar
  ingress_security_rules {
    protocol    = "6" # TCP
    source      = "0.0.0.0/0"
    stateless   = false
    tcp_options {
      min = 22
      max = 22
    }
  }

  # ICMP (ping) desde VCN 2
  ingress_security_rules {
    protocol  = "1" # ICMP
    source    = var.vcn_2_cidr
    stateless = false
  }

  # Todo el tráfico desde VCN 2 (peering)
  ingress_security_rules {
    protocol  = "all"
    source    = var.vcn_2_cidr
    stateless = false
  }
}

resource "oci_core_subnet" "subnet_1" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.vcn_1.id
  cidr_block                 = var.subnet_1_cidr
  display_name               = "subnet-vcn-1"
  dns_label                  = "subnet1"
  route_table_id             = oci_core_route_table.rt_1.id
  security_list_ids          = [oci_core_security_list.sl_1.id]
  prohibit_public_ip_on_vnic = false
}

# ============================================
# VCN 2
# ============================================
resource "oci_core_vcn" "vcn_2" {
  compartment_id = var.compartment_ocid
  cidr_blocks    = [var.vcn_2_cidr]
  display_name   = "vcn-2"
  dns_label      = "vcn2"
}

resource "oci_core_internet_gateway" "igw_2" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_2.id
  display_name   = "igw-vcn-2"
  enabled        = true
}

resource "oci_core_route_table" "rt_2" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_2.id
  display_name   = "rt-vcn-2"

  route_rules {
    network_entity_id = oci_core_internet_gateway.igw_2.id
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
  }

  # Ruta al peering con VCN 1
  route_rules {
    network_entity_id = oci_core_local_peering_gateway.lpg_2.id
    destination       = var.vcn_1_cidr
    destination_type  = "CIDR_BLOCK"
  }
}

resource "oci_core_security_list" "sl_2" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn_2.id
  display_name   = "sl-vcn-2"

  # Permitir todo el tráfico de salida
  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
    stateless   = false
  }

  # SSH desde cualquier lugar
  ingress_security_rules {
    protocol    = "6" # TCP
    source      = "0.0.0.0/0"
    stateless   = false
    tcp_options {
      min = 22
      max = 22
    }
  }

  # ICMP (ping) desde VCN 1
  ingress_security_rules {
    protocol  = "1" # ICMP
    source    = var.vcn_1_cidr
    stateless = false
  }

  # Todo el tráfico desde VCN 1 (peering)
  ingress_security_rules {
    protocol  = "all"
    source    = var.vcn_1_cidr
    stateless = false
  }
}

resource "oci_core_subnet" "subnet_2" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.vcn_2.id
  cidr_block                 = var.subnet_2_cidr
  display_name               = "subnet-vcn-2"
  dns_label                  = "subnet2"
  route_table_id             = oci_core_route_table.rt_2.id
  security_list_ids          = [oci_core_security_list.sl_2.id]
  prohibit_public_ip_on_vnic = false
}
